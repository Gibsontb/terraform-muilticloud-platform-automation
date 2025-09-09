# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: MIGRATION.md
# Version: 4.8
# Date: 2025-08-21
# ============================================================
# Migration Hooks

CLI helpers are under `scripts/migration/`:
- `aws-datasync.sh` — skeleton to create and run a DataSync task
- `azcopy.ps1` — PowerShell wrapper for Azure storage copy
- `gsutil-rsync.sh` — fast GCS rsync
- `oci-os-sync.sh` — upload to OCI Object Storage

You can call these from the **orchestrator** as a post-step if desired.