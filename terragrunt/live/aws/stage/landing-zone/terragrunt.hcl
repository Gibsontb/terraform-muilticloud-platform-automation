# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/landing-zone/terragrunt.hcl
# Version: 4.6
# Date: 2025-09-01
# ============================================================

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket         = "tg-terraform-state"
    key            = "aws/stage/landing-zone/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}

terraform {
  source = "../../../../../providers/aws/landing-zone"
}

inputs =   {"name": "tg-aws-lz-stg", "region": "us-east-1", "cidr_block": "10.10.0.0/16", "az_count": 2}