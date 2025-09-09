# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/lns-liftshift-ec2/terragrunt.hcl
# Version: 4.8
# Date: 2025-08-31
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    bucket         = "tg-terraform-state"
    key            = "aws/stage/lns-liftshift-ec2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}
    terraform {
      source = "../../../../../providers/aws/lns-liftshift-ec2"
    }
    inputs = {
  "name": "lns-liftshift-ec2-aws-auto"
}