# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/lns-liftshift-instance/terragrunt.hcl
# Version: 5.0
# Date: 2025-08-30
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    bucket         = "tg-terraform-state"
    key            = "aws/stage/lns-liftshift-instance/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}
    terraform {
      source = "../../../../../providers/aws/lns-liftshift-instance"
    }
    inputs = {
  "name": "lns-liftshift-instance-aws-auto"
}