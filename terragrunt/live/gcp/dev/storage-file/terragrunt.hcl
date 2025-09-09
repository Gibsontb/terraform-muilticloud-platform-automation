# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/storage-file/terragrunt.hcl
# Version: 2.8
# Date: 2025-08-30
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/dev/storage-file" }
}
terraform { source = "../../../../../providers/gcp/storage-file" }
inputs = {
  "name": "gcp-dev-file",
  "project": "CHANGE_ME_PROJECT",
  "zone": "us-central1-a",
  "network": "default",
  "reserved_ip_range": "10.0.80.0/29"
}