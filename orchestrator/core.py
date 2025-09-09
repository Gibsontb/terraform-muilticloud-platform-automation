# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: orchestrator/core.py
# Version: 2.6
# Date: 2025-09-06
# ============================================================
import os, subprocess, json, sys, shlex, platform
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]

CLOUDS = ["aws","azure","gcp","oci"]
STACKS = {
    "aws": ["landing-zone","lns-liftshift-ec2","lns-liftshift-instance","k8s-cluster","storage-object","storage-file","storage-block","private-endpoints","replication-object","db-postgres","queue"],
    "azure": ["landing-zone","lns-liftshift-vm","lns-liftshift-instance","k8s-cluster","storage-object","storage-file","storage-block","private-endpoints","replication-object","db-postgres","queue"],
    "gcp": ["landing-zone","lns-liftshift-vm","lns-liftshift-instance","k8s-cluster","storage-object","storage-file","storage-block","private-endpoints","replication-object","db-postgres","queue"],
    "oci": ["landing-zone","lns-liftshift-instance","k8s-cluster","storage-object","storage-file","storage-block","private-service-gateway","replication-object","db-autonomous","queue"]
}
ENVS = ["dev","stage","prod"]

PIPELINES = {
    "aws": ["landing-zone","private-endpoints","storage-object","storage-file","k8s-cluster","db-postgres","queue"],
    "azure": ["landing-zone","storage-object","storage-file","k8s-cluster","db-sql","queue"],
    "gcp": ["landing-zone","storage-object","storage-file","k8s-cluster","db-postgres","queue"],
    "oci": ["landing-zone","storage-object","storage-file","k8s-cluster","db-autonomous","queue"]
}


def sh(cmd, check=True, capture=False, env=None):
    if capture:
        return subprocess.run(cmd, shell=True, check=check, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True).stdout
    return subprocess.run(cmd, shell=True, check=check, env=env)

def detected_clouds():
    found = []
    try:
        if sh("aws sts get-caller-identity", check=False).returncode == 0:
            found.append("aws")
    except Exception:
        pass
    try:
        if sh("az account show", check=False).returncode == 0:
            found.append("azure")
    except Exception:
        pass
    try:
        # gcloud returns 0 but prints a value; ignore output
        rc = sh("gcloud config get-value account --quiet", check=False).returncode
        if rc == 0:
            found.append("gcp")
    except Exception:
        pass
    try:
        if os.path.exists(os.path.expanduser("~/.oci/config")):
            if sh("oci iam region list", check=False).returncode == 0:
                found.append("oci")
    except Exception:
        pass
    return found

def write_tfvars(provider, stack, kv):
    target = REPO_ROOT / "providers" / provider / stack / "terraform.auto.tfvars"
    target.parent.mkdir(parents=True, exist_ok=True)
    lines = []
    for k, v in kv.items():
        if isinstance(v, str):
            lines.append(f'{k} = "{v}"')
        elif isinstance(v, bool):
            lines.append(f'{k} = {str(v).lower()}')
        else:
            lines.append(f"{k} = {json.dumps(v)}")
    data = "\n".join(lines) + "\n"
    target.write_text(data, encoding="utf-8")
    return target

def run_stack(provider, env, stack, terragrunt=True, auto_approve=True):
    # Cross-platform: call bin/mcp or bin/mcp.ps1 depending on OS
    is_windows = platform.system().lower().startswith("win")
    if is_windows:
        cmd = f'./bin/mcp.ps1 -Provider {provider} -Env {env} -Stack {stack} {"-UseTerragrunt" if terragrunt else ""} {"-Yes" if auto_approve else ""}'
        return sh(cmd, check=True)
    else:
        cmd = f'bin/mcp --provider {provider} --env {env} --stack {stack} {"--terragrunt" if terragrunt else ""} {"--yes" if auto_approve else ""}'
        return sh(cmd, check=True)

def generate_defaults(provider, stack):
    # Minimal defaults per stack; user can override via survey
    if provider == "aws" and stack == "landing-zone":
        return {"name":"lz-aws","region":"us-east-1","cidr_block":"10.0.0.0/16","subnet_edge":"10.0.0.0/24","subnet_app":"10.0.1.0/24"}
    if provider == "aws" and stack in ("lns-liftshift-ec2","lns-liftshift-instance"):
        return {"name":"lns-aws","region":"us-east-1","cidr_block":"10.1.0.0/16","instance_type":"t3.large","ami_filter_name":"amzn2-ami-hvm-*-x86_64-gp2","key_name":"CHANGEME"}
    if provider == "aws" and stack == "k8s-cluster":
        return {"name":"eks-aws","region":"us-east-1","k8s_version":"1.29","vpc_id":"REPLACE","subnet_ids":["REPLACE1","REPLACE2"],"node_instance_type":"t3.large","node_desired":1}

    if provider == "azure" and stack == "landing-zone":
        return {"name":"lz-az","location":"eastus","address_space":"10.2.0.0/16","subnet_edge":"10.2.0.0/24","subnet_app":"10.2.1.0/24","principal_object_id":"00000000-0000-0000-0000-000000000000"}
    if provider == "azure" and stack in ("lns-liftshift-vm","lns-liftshift-instance"):
        return {"name":"lns-az","location":"eastus","address_space":"10.3.0.0/16","subnet_edge":"10.3.0.0/24","subnet_app":"10.3.1.0/24","vm_size":"Standard_D4s_v5","admin_username":"ubuntu","ssh_public_key":"ssh-rsa REPLACE"}
    if provider == "azure" and stack == "k8s-cluster":
        return {"name":"aks-az","location":"eastus","k8s_version":"1.29.0","subnet_id":"REPLACE","vm_size":"Standard_D4s_v5","node_count":2}

    if provider == "gcp" and stack == "landing-zone":
        return {"name":"lz-gcp","project":"CHANGE_ME_PROJECT","region":"us-central1","subnet_edge":"10.4.0.0/24","subnet_app":"10.4.1.0/24","group_email":"ops@yourdomain.tld"}
    if provider == "gcp" and stack in ("lns-liftshift-vm","lns-liftshift-instance"):
        return {"name":"lns-gcp","project":"CHANGE_ME_PROJECT","region":"us-central1","zone":"us-central1-a","subnet_edge":"10.5.0.0/24","subnet_app":"10.5.1.0/24","machine_type":"e2-standard-4"}
    if provider == "gcp" and stack == "k8s-cluster":
        return {"name":"gke-gcp","project":"CHANGE_ME_PROJECT","region":"us-central1","network":"default","subnetwork":"default","node_count":2,"machine_type":"e2-standard-4"}

    if provider == "oci" and stack == "landing-zone":
        return {"name":"lz-oci","region":"us-ashburn-1","cidr_block":"10.6.0.0/16","tenancy_ocid":"ocid1.tenancy.oc1..REPLACE","user_ocid":"ocid1.user.oc1..REPLACE","fingerprint":"RE:PL:AC:E","private_key_path":"~/.oci/oci_api_key.pem","compartment_ocid":"ocid1.compartment.oc1..REPLACE"}
    if provider == "oci" and stack == "lns-liftshift-instance":
        return {"name":"lns-oci","cidr_block":"10.7.0.0/16","compartment_ocid":"ocid1.compartment.oc1..REPLACE","tenancy_ocid":"ocid1.tenancy.oc1..REPLACE","shape":"VM.Standard3.Flex","image_ocid":"ocid1.image.oc1..REPLACE","ssh_public_key":"ssh-rsa REPLACE"}
    if provider == "oci" and stack == "k8s-cluster":
        return {"name":"oke-oci","compartment_ocid":"ocid1.compartment.oc1..REPLACE","vcn_id":"ocid1.vcn.oc1..REPLACE","lb_subnet_ids":["REPLACE1"],"worker_subnet_ids":["REPLACE2"],"k8s_version":"v1.29.1","shape":"VM.Standard3.Flex","node_count":2}
    return {}

def survey(defaults):
    answers = {}
    for k, v in defaults.items():
        prompt = f"{k} [{v}]> "
        try:
            # Use input() even when defaults are present
            typed = input(prompt).strip()
        except EOFError:
            typed = ""
        if typed == "":
            answers[k] = v
        else:
            # try to parse lists and numbers
            if typed.startswith("[") or typed.startswith("{"):
                try:
                    answers[k] = json.loads(typed)
                except Exception:
                    answers[k] = typed
            elif typed.isdigit():
                answers[k] = int(typed)
            else:
                answers[k] = typed
    return answers

def orchestrate(provider, env, stack, non_interactive=False, input_json=None, auto_run=True, with_extras=False):
    if non_interactive and input_json:
        with open(input_json, "r", encoding="utf-8") as f:
            kv = json.load(f)
    else:
        defaults = generate_defaults(provider, stack)
        print("Provide values (press Enter to accept defaults):")
        kv = survey(defaults)
    tfvars = write_tfvars(provider, stack, kv)
    print(f"[orchestrator] wrote {tfvars}")
    if auto_run:
        print(f"[orchestrator] running {provider}/{env}/{stack} ...")
        run_stack(provider, env, stack, terragrunt=True, auto_approve=True)
        if with_extras:
            guided_extras(provider, env, stack)
    return 0


def terragrunt_outputs(provider, env, stack):
    # Read outputs via terragrunt if directory exists
    d = REPO_ROOT / "terragrunt" / "live" / provider / env / stack
    if not d.exists():
        return {}
    try:
        import subprocess, json as _json
        p = subprocess.run("terragrunt output -json", cwd=str(d), shell=True, check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        data = _json.loads(p.stdout or "{}")
        return {k: v.get("value") for k, v in data.items()}
    except Exception:
        return {}


def guided_extras(provider, env, last_stack):
    # simple prompt helpers
    def ask_yesno(q):
        try:
            a = input(q + " [y/N]> ").strip().lower()
        except EOFError:
            a = ""
        return a in ("y","yes")
    def ask(name, default=""):
        try:
            v = input(f"{name} [{default}]> ").strip()
        except EOFError:
            v = ""
        return v or default

    if provider == "aws" and last_stack == "landing-zone":
        outs = terragrunt_outputs(provider, env, last_stack)
        vpc_id = outs.get("vpc_id","REPLACE")
        subs = [outs.get("subnet_edge_id"), outs.get("subnet_app_id")]
        if ask_yesno("Configure AWS VPC Endpoints now?"):
            kv = {
                "region": ask("region","us-east-1"),
                "vpc_id": vpc_id,
                "subnet_ids": subs if all(subs) else ["REPLACE1","REPLACE2"]
            }
            write_tfvars(provider, "private-endpoints", kv)
            run_stack(provider, env, "private-endpoints", terragrunt=True, auto_approve=True)

    if provider == "azure" and last_stack == "storage-object":
        if ask_yesno("Create Azure Private Endpoint to the storage account?"):
            kv = {
                "name": ask("name","pe-storage"),
                "location": ask("location","eastus"),
                "resource_id": ask("resource_id","/subscriptions/000/resourceGroups/rg/providers/Microsoft.Storage/storageAccounts/ACC"),
                "subnet_id": ask("subnet_id","/subscriptions/000/resourceGroups/rg/providers/Microsoft.Network/virtualNetworks/VNET/subnets/app"),
                "group_ids": ["blob"]
            }
            write_tfvars(provider, "private-endpoints", kv)
            run_stack(provider, env, "private-endpoints", terragrunt=True, auto_approve=True)

    if provider == "gcp" and last_stack == "storage-object":
        if ask_yesno("Create GCP Storage Transfer job (GCS→GCS replication)?"):
            kv = {
                "name": ask("name","xfer"),
                "project": ask("project","CHANGE_ME_PROJECT"),
                "schedule_start_date": ask("schedule_start_date","2025-01-01"),
                "source_bucket": ask("source_bucket","src-bucket"),
                "dest_bucket": ask("dest_bucket","dst-bucket")
            }
            write_tfvars(provider, "replication-transfer", kv)
            run_stack(provider, env, "replication-transfer", terragrunt=True, auto_approve=True)

    if provider == "oci" and last_stack == "landing-zone":
        outs = terragrunt_outputs(provider, env, last_stack)
        vcn_id = outs.get("vcn_id","ocid1.vcn.oc1..REPLACE")
        comp = ask("compartment_ocid","ocid1.compartment.oc1..REPLACE")
        if ask_yesno("Create OCI Service Gateway for private access?"):
            kv = {"name":"svc-gw","compartment_ocid":comp,"vcn_id":vcn_id}
            write_tfvars(provider, "private-service-gateway", kv)
            run_stack(provider, env, "private-service-gateway", terragrunt=True, auto_approve=True)

    if ask_yesno("Run a data migration helper (aws-datasync / azcopy / gsutil / oci os)?"):
        print("Check scripts/migration/* for helper scripts. Invoke the one matching your cloud.")


def run_pipeline(provider, env, with_extras=True):
    steps = PIPELINES.get(provider, [])
    if not steps:
        print(f"No pipeline for provider {provider}")
        return 2
    for s in steps:
        print(f"[pipeline] -> {provider}/{env}/{s}")
        orchestrate(provider, env, s, non_interactive=False, input_json=None, auto_run=True, with_extras=with_extras)
    return 0