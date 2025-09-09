# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: STORAGE.md
# Version: 7.6
# Date: 2025-09-06
# ============================================================
# Storage Foundations

This repo now includes **object, file, and block** storage stacks across **AWS, Azure, GCP, and OCI**.

## Object
- **AWS S3**: versioning, SSE-S3/KMS, public access block, lifecycle (noncurrent versions)
- **Azure Blob**: Storage Account + private container, versioning & soft delete, replication (LRS by default)
- **GCP GCS**: UBLA on, versioning, lifecycle by newer versions
- **OCI Object**: private bucket, versioning on

## File
- **AWS EFS**: encrypted FS, SG for NFS, mount targets per subnet
- **Azure Files**: Storage Account + SMB share with quota
- **GCP Filestore**: instance with capacity/tier, reserved IP range
- **OCI FSS**: filesystem, mount target, export

## Block
- **AWS EBS** volume
- **Azure Managed Disk**
- **GCP Persistent Disk**
- **OCI Block Volume**

### Where to run
Pick a stack and run with the Wizard or Orchestrator, e.g.:
```bash
# Wizard creates tfvars
bin/mcp --wizard
# Apply (Terragrunt)
bin/mcp --provider aws --env dev --stack storage-object --terragrunt --yes
```
Windows (PowerShell):
```powershell
./bin/mcp.ps1 -Wizard
./bin/mcp.ps1 -Provider azure -Env dev -Stack storage-file -UseTerragrunt -Yes
```

### Inputs
See `providers/<cloud>/<storage-*>/variables.tf`. Most stacks require a region/location and a resource name; file storage often needs VPC/network and subnets.

### Notes
- Buckets/Accounts names must be globally unique in their cloud.
- For private access (VPC endpoints, Private Endpoints, PSC, Service Gateway), we can wire those next.
- OCI backends still need your chosen backend (Terraform Cloud or S3-compatible).