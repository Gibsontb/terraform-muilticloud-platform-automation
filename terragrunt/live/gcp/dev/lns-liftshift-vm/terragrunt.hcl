# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/lns-liftshift-vm/terragrunt.hcl
# Version: 2.4
# Date: 2025-09-01
# ============================================================

remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket = "tg-terraform-state"
    prefix = "gcp/dev/lns-liftshift-vm"
  }
}

terraform {
  source = "../../../../../providers/gcp/lns-liftshift-vm"
}

inputs =   {"name": "tg-gcp-lns", "project": "my-gcp-project-id", "region": "us-central1", "zone": "us-central1-a", "subnet_edge": "10.5.0.0/24", "subnet_app": "10.5.1.0/24", "machine_type": "e2-standard-4"}