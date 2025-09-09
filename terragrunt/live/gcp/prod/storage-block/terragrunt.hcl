# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/prod/storage-block/terragrunt.hcl
# Version: 4.0
# Date: 2025-08-24
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/prod/storage-block" }
}
terraform { source = "../../../../../providers/gcp/storage-block" }
inputs = {
  "name": "gcp-prod-block",
  "project": "CHANGE_ME_PROJECT",
  "zone": "us-central1-a",
  "size_gb": 200
}