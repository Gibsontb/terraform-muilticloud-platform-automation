# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/prod/storage-object/terragrunt.hcl
# Version: 4.4
# Date: 2025-08-22
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/prod/storage-object" }
}
terraform { source = "../../../../../providers/gcp/storage-object" }
inputs = {
  "name": "gcp-prod-object",
  "project": "CHANGE_ME_PROJECT",
  "location": "US"
}