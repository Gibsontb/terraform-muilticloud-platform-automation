# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/storage-block/terragrunt.hcl
# Version: 5.4
# Date: 2025-08-17
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/stage/storage-block" }
}
terraform { source = "../../../../../providers/gcp/storage-block" }
inputs = {
  "name": "gcp-stage-block",
  "project": "CHANGE_ME_PROJECT",
  "zone": "us-central1-a",
  "size_gb": 200
}