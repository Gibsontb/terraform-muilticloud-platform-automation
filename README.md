# ============================================================
# Author: TGibson
# File: README.md
# Repo: multicloud-terraform-platform
# Version: 6.8
# Date: 2025-08-11
# ============================================================

# Multicloud Terraform Platform

A ready-to-run structure for AWS, Azure, GCP, and Oracle Cloud (OCI) with:
- Opinionated landing zones
- Lift-and-shift VM targets
- CI/CD (GitHub Actions)
- Security & policy checks
- Environment overlays

## Quick start
1. Choose a cloud root (e.g., `providers/aws/landing-zone`).
2. `backend.tf` files are included for each cloud. Update values directly in those files.
3. Create a `terraform.tfvars` (or use `-var` flags) with required variables.
4. Run:
 ```bash
 terraform init
 terraform plan
 terraform apply
 ```

## Environments
Use `envs/` for shared tfvars/backends per `dev|stage|prod` as you scale.


## Remote state bootstrap (run first)

Use these Terraform bootstrappers to provision state storage per cloud:

- **AWS**: `bootstrap/aws/state` → creates **S3 bucket** and **DynamoDB lock table**.  
  - After apply, ensure provider roots use the same bucket/table in their `backend.tf`.
- **Azure**: `bootstrap/azure/state` → creates **Resource Group**, **Storage Account**, and **tfstate container**.  
  - Point provider roots’ `backend.tf` to these values.
- **GCP**: `bootstrap/gcp/state` → creates a **GCS bucket** with versioning and uniform access.  
  - Provider roots’ `backend.tf` already expects a bucket and prefix.
- **OCI**: `bootstrap/oci/state` → creates an **Object Storage bucket**.  
  - Terraform has no native OCI backend; choose **Terraform Cloud**, local backend, or configure the S3-compatible endpoint for the `s3` backend against OCI Object Storage if your tenancy enables it.

### One-liners
```
# AWS
make -C bootstrap/aws/state plan && make -C bootstrap/aws/state apply
# Azure
make -C bootstrap/azure/state plan && make -C bootstrap/azure/state apply
# GCP
make -C bootstrap/gcp/state plan && make -C bootstrap/gcp/state apply
# OCI
make -C bootstrap/oci/state plan && make -C bootstrap/oci/state apply
```


### Pre-flight checks
- Verifies Terraform is installed.
- Verifies cloud CLI login for the selected provider (AWS/Azure/GCP/OCI).
- If a check fails, you can stop or continue at your own risk.