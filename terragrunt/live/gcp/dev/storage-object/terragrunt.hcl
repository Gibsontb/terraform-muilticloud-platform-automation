# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/storage-object/terragrunt.hcl
# Version: 3.0
# Date: 2025-08-29
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/dev/storage-object" }
}
terraform { source = "../../../../../providers/gcp/storage-object" }
inputs = {
  "name": "gcp-dev-object",
  "project": "CHANGE_ME_PROJECT",
  "location": "US"
}