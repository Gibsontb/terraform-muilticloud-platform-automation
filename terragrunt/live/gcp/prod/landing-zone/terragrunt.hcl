# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/prod/landing-zone/terragrunt.hcl
# Version: 3.4
# Date: 2025-08-27
# ============================================================

remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket = "tg-terraform-state"
    prefix = "gcp/prod/landing-zone"
  }
}

terraform {
  source = "../../../../../providers/gcp/landing-zone"
}

inputs =   {"name": "tg-gcp-lz-prd", "project": "my-gcp-project-id", "region": "us-central1", "subnet_edge": "10.24.0.0/24", "subnet_app": "10.24.1.0/24"}