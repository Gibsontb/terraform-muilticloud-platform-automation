# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/landing-zone/terragrunt.hcl
# Version: 4.8
# Date: 2025-08-20
# ============================================================

remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket = "tg-terraform-state"
    prefix = "gcp/stage/landing-zone"
  }
}

terraform {
  source = "../../../../../providers/gcp/landing-zone"
}

inputs =   {"name": "tg-gcp-lz-stg", "project": "my-gcp-project-id", "region": "us-central1", "subnet_edge": "10.14.0.0/24", "subnet_app": "10.14.1.0/24"}