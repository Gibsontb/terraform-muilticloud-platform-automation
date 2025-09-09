# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/storage-block/terragrunt.hcl
# Version: 2.6
# Date: 2025-08-31
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/dev/storage-block" }
}
terraform { source = "../../../../../providers/gcp/storage-block" }
inputs = {
  "name": "gcp-dev-block",
  "project": "CHANGE_ME_PROJECT",
  "zone": "us-central1-a",
  "size_gb": 200
}