# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/landing-zone/terragrunt.hcl
# Version: 2.0
# Date: 2025-09-03
# ============================================================

remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket = "tg-terraform-state"
    prefix = "gcp/dev/landing-zone"
  }
}

terraform {
  source = "../../../../../providers/gcp/landing-zone"
}

inputs =   {"name": "tg-gcp-lz", "project": "my-gcp-project-id", "region": "us-central1", "subnet_edge": "10.4.0.0/24", "subnet_app": "10.4.1.0/24"}