# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: orchestrator/preflight.py
# Version: 3.0
# Date: 2025-09-04
# ============================================================
import subprocess, json, shlex
from ipaddress import ip_network

def _run(cmd):
    try:
        p = subprocess.run(cmd, shell=True, check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        return p.stdout.strip(), 0
    except subprocess.CalledProcessError as e:
        return e.stdout.strip(), e.returncode

def check_tokens(provider: str) -> list[str]:
    msgs = []
    if provider == "aws":
        out, rc = _run("aws sts get-caller-identity --output json")
        if rc != 0: msgs.append("AWS: not authenticated (aws sts get-caller-identity failed)")
    elif provider == "azure":
        out, rc = _run("az account show -o json")
        if rc != 0: msgs.append("Azure: not authenticated (az account show failed)")
        else:
            tok, rc2 = _run("az account get-access-token --resource https://management.azure.com/ -o json")
            if rc2 == 0:
                try:
                    j = json.loads(tok)
                    msgs.append(f"Azure token expiresOn: {j.get('expiresOn','unknown')}")
                except Exception:
                    pass
    elif provider == "gcp":
        out, rc = _run("gcloud config list account --format=json")
        if rc != 0: msgs.append("GCP: not authenticated (gcloud config list account failed)")
        else:
            _run("gcloud auth print-identity-token --quiet")
    elif provider == "oci":
        out, rc = _run("oci session validate")
        if rc != 0:
            out2, rc2 = _run("oci os ns get")
            if rc2 != 0: msgs.append("OCI: not authenticated (oci session validate / os ns get failed)")
    return msgs

def cidr_sanity(vpc_cidr: str, edge_cidr: str, app_cidr: str) -> list[str]:
    msgs = []
    try:
        vpc = ip_network(vpc_cidr, strict=False)
        edge = ip_network(edge_cidr, strict=False)
        app  = ip_network(app_cidr, strict=False)
        if not (edge.subnet_of(vpc) and app.subnet_of(vpc)):
            msgs.append("Subnets must be within the VPC/VNet CIDR.")
        if edge.overlaps(app):
            msgs.append("Edge/Public and App/Private subnets must not overlap.")
    except Exception as e:
        msgs.append(f"CIDR parse error: {e}")
    return msgs

def check_basic_quotas(provider: str, region: str) -> list[str]:
    msgs = []
    if provider == "aws":
        # Check VPCs used vs a common soft limit (5 per region for many accounts)
        out, rc = _run("aws ec2 describe-vpcs --query 'Vpcs[*].VpcId' --output json")
        if rc == 0:
            try:
                used = len(json.loads(out))
                if used >= 4:
                    msgs.append(f"AWS: {used} VPCs already exist in region; ensure your quota allows another.")
            except Exception:
                pass
    elif provider == "azure":
        out, rc = _run(f"az vm list-usage -l {shlex.quote(region)} -o json")
        if rc == 0:
            try:
                items = json.loads(out)
                for it in items:
                    if it.get('name',{}).get('value') == 'cores':
                        used = it.get('currentValue',0); limit = it.get('limit',0)
                        if limit - used < 4:
                            msgs.append(f"Azure: low vCPU headroom in {region}: {used}/{limit}")
            except Exception:
                pass
    elif provider == "gcp":
        out, rc = _run(f"gcloud compute regions describe {shlex.quote(region)} --format=json")
        if rc == 0:
            try:
                data = json.loads(out); qs = data.get('quotas',[])
                for q in qs:
                    if q.get('metric') == 'CPUS':
                        used = q.get('usage',0); limit = q.get('limit',0)
                        if limit - used < 4:
                            msgs.append(f"GCP: low CPU quota in {region}: {used}/{limit}")
                        break
            except Exception:
                pass
    elif provider == "oci":
        # Attempt a general limits call (may require specific AD/service names; best-effort)
        out, rc = _run("oci limits limit-value list --all --service-name core")
        if rc != 0:
            msgs.append("OCI: could not query limits (best-effort check only)")
    return msgs

def preflight_strict(provider, region, vpc_cidr, edge_cidr, app_cidr):
    from ipaddress import ip_network
    crits=[]; notes=[]
    # auth gate
    notes.append('preflight placeholder')
    # cidr sanity
    try:
        v=ip_network(vpc_cidr, strict=False); e=ip_network(edge_cidr, strict=False); a=ip_network(app_cidr, strict=False)
        if not e.subnet_of(v) or not a.subnet_of(v): crits.append('Subnets must be within the VPC/VNet CIDR.')
        if e.overlaps(a): crits.append('Edge/Public and App/Private subnets must not overlap.')
    except Exception as ex:
        crits.append(f'CIDR parse error: {ex}')
    return crits, notes