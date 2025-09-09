# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: NETWORKING.md
# Version: 5.4
# Date: 2025-08-18
# ============================================================
# Networking Baseline (All Providers)

Each landing-zone uses a dedicated networking module to stand up core primitives:

## AWS
- **VPC** with DNS support
- **Subnets**: `edge` (public), `app` (private)
- **Internet Gateway** and **NAT Gateway**
- **Route tables** wired correctly
- Optional **Flow Logs** (CloudWatch/S3 via destination ARN)

Inputs:
- `cidr_block`, `subnet_edge`, `subnet_app`, `region`

## Azure
- **Resource Group**, **VNet**, subnets `edge` and `app`
- Optional **NAT Gateway** (attached to app)
- **NSGs** associated per subnet

Inputs:
- `location`, `address_space`, `subnet_edge`, `subnet_app`

## GCP
- **VPC** (custom mode), subnets `edge` and `app`
- **Cloud Router** + **Cloud NAT** for egress
- Baseline firewall rule for SSH (adjust as needed)

Inputs:
- `project`, `region`, `subnet_edge`, `subnet_app`

## OCI
- **VCN**, subnets `edge` (public) & `app` (private)
- **Internet Gateway**, **NAT Gateway**, **Route Tables**
- Updated default security list for egress + SSH

Inputs:
- `compartment_ocid`, `cidr_block`, `subnet_edge`, `subnet_app`

---

## Using from landing-zone
The landing-zone stacks under `providers/<cloud>/landing-zone` invoke these modules and output IDs you can feed to compute/database/LB stacks, or to `k8s-cluster`.

## Orchestrator & Wizard
- **Wizard** prompts now include **AWS** `edge/app` subnets.
- **Orchestrator defaults** include subnet values for AWS; Azure/GCP already had them.

## Notes
- CIDR sizes here are small and for starters. Adjust as needed for your environment.
- Endpoint/private-link, peering, and hybrid connectivity can be added as follow-on modules — say the word and we’ll wire those too.