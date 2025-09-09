# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/lns-liftshift-vm/terragrunt.hcl
# Version: 5.2
# Date: 2025-08-18
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/stage/lns-liftshift-vm" }
}
    terraform {
      source = "../../../../../providers/gcp/lns-liftshift-vm"
    }
    inputs = {
  "name": "lns-gcp",
  "project": "CHANGE_ME_PROJECT",
  "region": "us-central1",
  "zone": "us-central1-a",
  "subnet_edge": "10.5.0.0/24",
  "subnet_app": "10.5.1.0/24",
  "machine_type": "e2-standard-4"
}