# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/prod/landing-zone/terragrunt.hcl
# Version: 3.2
# Date: 2025-09-08
# ============================================================

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket         = "tg-terraform-state"
    key            = "aws/prod/landing-zone/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}

terraform {
  source = "../../../../../providers/aws/landing-zone"
}

inputs =   {"name": "tg-aws-lz-prd", "region": "us-east-1", "cidr_block": "10.20.0.0/16", "az_count": 3}