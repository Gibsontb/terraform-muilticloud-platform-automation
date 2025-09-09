# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/lns-liftshift-instance/terragrunt.hcl
# Version: 5.0
# Date: 2025-08-19
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/stage/lns-liftshift-instance" }
}
    terraform {
      source = "../../../../../providers/gcp/lns-liftshift-instance"
    }
    inputs = {
  "name": "lns-gcp-inst",
  "project": "CHANGE_ME_PROJECT",
  "region": "us-central1",
  "zone": "us-central1-a",
  "subnet_edge": "10.9.0.0/24",
  "subnet_app": "10.9.1.0/24",
  "machine_type": "e2-standard-4"
}