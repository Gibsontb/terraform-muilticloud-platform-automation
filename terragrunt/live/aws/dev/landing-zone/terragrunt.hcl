# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/dev/landing-zone/terragrunt.hcl
# Version: 1.8
# Date: 2025-08-16
# ============================================================

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket         = "tg-terraform-state"
    key            = "aws/dev/landing-zone/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}

terraform {
  source = "../../../../../providers/aws/landing-zone"
}

inputs =   {"name": "tg-aws-lz", "region": "us-east-1", "cidr_block": "10.0.0.0/16", "az_count": 2}