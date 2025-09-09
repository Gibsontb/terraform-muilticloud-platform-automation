# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/storage-object/terragrunt.hcl
# Version: 5.8
# Date: 2025-08-15
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/stage/storage-object" }
}
terraform { source = "../../../../../providers/gcp/storage-object" }
inputs = {
  "name": "gcp-stage-object",
  "project": "CHANGE_ME_PROJECT",
  "location": "US"
}