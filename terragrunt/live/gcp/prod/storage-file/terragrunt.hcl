# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/prod/storage-file/terragrunt.hcl
# Version: 4.2
# Date: 2025-08-23
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/prod/storage-file" }
}
terraform { source = "../../../../../providers/gcp/storage-file" }
inputs = {
  "name": "gcp-prod-file",
  "project": "CHANGE_ME_PROJECT",
  "zone": "us-central1-a",
  "network": "default",
  "reserved_ip_range": "10.0.80.0/29"
}