# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: orchestrator/migration.py
# Version: 2.8
# Date: 2025-09-05
# ============================================================
import json, os, subprocess, sys
from pathlib import Path
from typing import Dict, Any, List

from core import REPO_ROOT, detected_clouds, generate_defaults, write_tfvars, run_stack, STACKS
from preflight import check_tokens, cidr_sanity, check_basic_quotas

class MigrationWizard:
    def __init__(self):
        self.provider = None
        self.env = "dev"
        self.answers: Dict[str, Any] = {}

    def _ask(self, q: str, default: str = "") -> str:
        try:
            v = input(f"{q} [{default}]> ").strip()
        except EOFError:
            v = ""
        return v or default

    def _yes(self, q: str) -> bool:
        try:
            v = input(q + " [y/N]> ").strip().lower()
        except EOFError:
            v = ""
        return v in ("y","yes")

    def detect_and_pick_provider(self) -> str:
        clouds = detected_clouds()
        if len(clouds) == 0:
            print("[migration] No cloud logins detected. Please login to at least one (aws/az/gcloud/oci) and re-run.")
            sys.exit(2)
        if len(clouds) == 1:
            self.provider = clouds[0]
            print(f"[migration] Detected {self.provider} — using it.")
            return self.provider
        print("[migration] Multiple clouds detected:", ", ".join(clouds))
        while True:
            p = self._ask("Which provider to use?", clouds[0])
            if p in clouds:
                self.provider = p
                return p
            print("Pick one of:", ", ".join(clouds))

    def ask_high_level(self):
        self.env = self._ask("Environment (dev/stage/prod)", "dev")
        self.answers["workload_type"] = self._ask("Workload type (vm|containers|db|mixed)", "mixed")
        self.answers["migration_mode"] = self._ask("Migration path (vm-liftshift|containerize|db-only|mixed)", "vm-liftshift")
        self.answers["source_type"] = self._ask("Source type (vmware|hyperv|kvm|baremetal)", "vmware")
        if self.answers["source_type"] == "vmware":
            self.answers["vcenter"] = self._ask("vCenter URL (https://vcenter.local/sdk)", "")
            self.answers["vc_user"] = self._ask("vCenter user", "")
            self.answers["vc_pass"] = self._ask("vCenter password", "")
        self.answers["region"] = self._ask("Region/Location", {
            "aws":"us-east-1","azure":"eastus","gcp":"us-central1","oci":"us-phoenix-1"
        }.get(self.provider, "us-east-1"))
        self.answers["name"] = self._ask("Name/prefix for resources", f"mcp-{self.provider}-{self.env}")
        self.answers["cidr_block"] = self._ask("VPC/VNet CIDR", "10.0.0.0/16")
        # basic subnets
        self.answers["subnet_edge"] = self._ask("Edge/Public subnet CIDR", "10.0.0.0/24")
        self.answers["subnet_app"]  = self._ask("App/Private subnet CIDR", "10.0.1.0/24")
        # Provider-specific required fields
        if self.provider == "gcp":
            self.answers["gcp_project"] = self._ask("GCP project ID", "CHANGE_ME_PROJECT")
        if self.provider == "oci":
            self.answers["oci_compartment_ocid"] = self._ask("OCI compartment OCID", "ocid1.compartment.oc1..REPLACE")
        if self.provider == "aws":
            self.answers["aws_profile"] = self._ask("AWS CLI profile (blank for default)", "")
        if self.provider == "azure":
            self.answers["azure_rg_base"] = self._ask("Azure resource group base name", f"rg-{self.env}")
        # data sizes
        self.answers["data_size_gb"] = int(self._ask("Approx data size to move (GB)", "50"))
        self.answers["downtime_ok"]  = self._yes("Is downtime acceptable during cutover?")


def preflight_checks(self):
    errs = []
    # Authentication validity / token hints
    errs += check_tokens(self.provider)
    # CIDR sanity
    errs += cidr_sanity(self.answers.get("cidr_block",""), self.answers.get("subnet_edge",""), self.answers.get("subnet_app",""))
    # Basic quotas
    errs += check_basic_quotas(self.provider, self.answers.get("region",""))
    if errs:
        print("[preflight] notes/warnings:")
        for e in errs:
            print(" -", e)
    # Allow user to adjust CIDRs if needed
    if any("Subnets must be within" in e or "must not overlap" in e for e in errs):
        print("[preflight] fix CIDRs:")
        self.answers["cidr_block"] = self._ask("VPC/VNet CIDR", self.answers["cidr_block"])
        self.answers["subnet_edge"] = self._ask("Edge/Public subnet CIDR", self.answers["subnet_edge"])
        self.answers["subnet_app"]  = self._ask("App/Private subnet CIDR", self.answers["subnet_app"])

    def plan_stacks(self) -> List[str]:
        mode = self.answers.get("migration_mode","vm-liftshift")
        if self.provider == "aws":
            if mode == "vm-liftshift":
                return ["landing-zone","private-endpoints","storage-file","lns-liftshift-ec2"]
            if mode == "containerize":
                return ["landing-zone","private-endpoints","container-registry","k8s-cluster"]
            if mode == "db-only":
                return ["landing-zone","db-postgres","db-migration"]
            return ["landing-zone","private-endpoints","storage-object","storage-file"]
        if self.provider == "azure":
            if mode == "vm-liftshift":
                return ["landing-zone","storage-file","private-endpoints","lns-liftshift-vm"]
            if mode == "containerize":
                return ["landing-zone","container-registry","k8s-cluster"]
            if mode == "db-only":
                return ["landing-zone","db-sql","db-migration"]
            return ["landing-zone","storage-object","storage-file","private-endpoints"]
        if self.provider == "gcp":
            if mode == "vm-liftshift":
                return ["landing-zone","storage-file","private-psc","lns-liftshift-vm"]
            if mode == "containerize":
                return ["landing-zone","container-registry","k8s-cluster"]
            if mode == "db-only":
                return ["landing-zone","db-postgres"]
            return ["landing-zone","storage-object","storage-file","private-psc"]
        if self.provider == "oci":
            if mode == "vm-liftshift":
                return ["landing-zone","storage-file","private-service-gateway","lns-liftshift-instance"]
            if mode == "containerize":
                return ["landing-zone","container-registry","k8s-cluster"]
            if mode == "db-only":
                return ["landing-zone","db-autonomous"]
            return ["landing-zone","storage-object","storage-file","private-service-gateway"]
        return []

    def write_inputs(self):
        p = self.provider; a = self.answers
        # landing-zone
        if p == "aws":
            write_tfvars(p, "landing-zone", {"name": a["name"], "region": a["region"], "cidr_block": a["cidr_block"], "subnet_edge": a["subnet_edge"], "subnet_app": a["subnet_app"]})
            write_tfvars(p, "private-endpoints", {"region": a["region"], "vpc_id": a.get("vpc_id","REPLACE"), "subnet_ids": a.get("subnet_ids", ["REPLACE1","REPLACE2"])})
            write_tfvars(p, "storage-object", {"name": f"{a['name']}-data", "region": a["region"]})
            write_tfvars(p, "storage-file", {"name": f"{a['name']}-efs", "region": a["region"], "vpc_id": a.get("vpc_id","REPLACE"), "subnet_ids": a.get("subnet_ids", ["REPLACE1","REPLACE2"])})
        if p == "azure":
            write_tfvars(p, "landing-zone", {"name": a["name"], "location": a["region"], "address_space": a["cidr_block"], "subnet_edge": a["subnet_edge"], "subnet_app": a["subnet_app"], "resource_group_base": a.get("azure_rg_base", f"rg-{self.env}")})
            write_tfvars(p, "storage-object", {"name": a["name"], "location": a["region"], "account_name": (a["name"].replace("-","")[:18] + "sa"), "container":"data"})
            write_tfvars(p, "storage-file", {"name": a["name"], "location": a["region"], "account_name": (a["name"].replace("-","")[:18] + "files"), "share_name":"share"})
        if p == "gcp":
            write_tfvars(p, "landing-zone", {"name": a["name"], "project": a.get("gcp_project","CHANGE_ME_PROJECT"), "region": a["region"], "subnet_edge": a["subnet_edge"], "subnet_app": a["subnet_app"]})
            write_tfvars(p, "storage-object", {"name": f"{a['name']}-data", "project": a.get("gcp_project","CHANGE_ME_PROJECT"), "location":"US"})
            write_tfvars(p, "storage-file", {"name": f"{a['name']}-filestore", "project":"CHANGE_ME_PROJECT", "zone": f"{a['region']}-a", "network":"default", "reserved_ip_range":"10.0.80.0/29"})
        if p == "oci":
            write_tfvars(p, "landing-zone", {"name": a["name"], "cidr_block": a["cidr_block"], "subnet_edge": a["subnet_edge"], "subnet_app": a["subnet_app"], "compartment_ocid": a.get("oci_compartment_ocid","ocid1.compartment.oc1..REPLACE")})
            write_tfvars(p, "storage-object", {"name": f"{a['name']}-data", "compartment_ocid": a.get("oci_compartment_ocid","ocid1.compartment.oc1..REPLACE")})

    def propose_data_move(self):
        p = self.provider; a = self.answers
        print("[migration] Proposed data transfer:")
        if p == "aws":
            tool = "aws DataSync" if a["data_size_gb"] > 10 else "aws s3 cp/rsync"
            print(f" - {tool}. See scripts/migration/aws-datasync.sh")
        if p == "azure":
            print(" - azcopy (scripts/migration/azcopy.ps1)")
        if p == "gcp":
            print(" - Storage Transfer (replication-transfer stack) or gsutil rsync (scripts/migration/gsutil-rsync.sh)")
        if p == "oci":
            print(" - OCI Object bulk upload (scripts/migration/oci-os-sync.sh)")
        if self.answers.get("migration_mode") == "db-only":
            if p == "aws":
                write_tfvars("aws","db-migration",{
                    "region": a["region"],
                    "replication_subnet_group_id": "REPLACE",
                    "source_engine": "postgres",
                    "target_engine": "postgres",
                    "source_endpoint": {"server_name":"src.host","port":"5432","username":"user","password":"pass","database_name":"db"},
                    "target_endpoint": {"server_name":"dst.host","port":"5432","username":"user","password":"pass","database_name":"db"}
                })
            if p == "azure":
                write_tfvars("azure","db-migration",{"name": f"{a['name']}-dbmi","location": a["region"],"resource_group_name": a.get("azure_rg_base", f"rg-{self.env}")})
        if self._yes("Do you want to queue the replication/transfer stack now (if available)?"):
            if p == "gcp":
                # minimal transfer job
                write_tfvars("gcp","replication-transfer",{
                    "name":"xfer", "project":"CHANGE_ME_PROJECT","schedule_start_date":"2025-01-01",
                    "source_bucket": f"{a['name']}-src","dest_bucket": f"{a['name']}-data"
                })

    from .preflight import preflight_strict

def run(self, auto_apply=True):
        self.detect_and_pick_provider()
        self.ask_high_level()
        self.preflight_checks()
        plan = self.plan_stacks()
        print("[migration] Plan:", " → ".join(plan))
        self.write_inputs()
        # Run stacks in order
        for s in plan:
            print(f"[migration] running {self.provider}/{self.env}/{s}")
            run_stack(self.provider, self.env, s, terragrunt=True, auto_approve=bool(auto_apply))

        # Optional Ansible pre-migration
        if self._yes("Run Ansible pre-migration playbook?"):
            extra = f"--extra-vars provider={self.provider} downtime={'true' if self.answers.get('downtime_ok') else 'false'}"
            os.system(f'"{REPO_ROOT}/bin/ansible-run" ansible/pre_migrate.yml {extra}')

        # VMware quiesce option
        if self.answers.get("source_type") == "vmware" and self._yes("Create VMware quiesced snapshot before data copy?"):
            if self.answers.get("vcenter") and self.answers.get("vc_user"):
                vm = self._ask("VM name to snapshot", "")
                os.system(f'"{REPO_ROOT}/scripts/vmware/quiesce.ps1" -VCenter "{self.answers["vcenter"]}" -User "{self.answers["vc_user"]}" -Password "{self.answers.get("vc_pass","")}" -VmName "{vm}"')
        self.propose_data_move()
        if self._yes("Run Ansible post-migration playbook?"):
            os.system(f'"{REPO_ROOT}/bin/ansible-run" ansible/post_migrate.yml')
        print("[migration] done")