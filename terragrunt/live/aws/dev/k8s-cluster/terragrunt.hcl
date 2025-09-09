# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/dev/k8s-cluster/terragrunt.hcl
# Version: 1.6
# Date: 2025-08-17
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    bucket         = "tg-terraform-state"
    key            = "aws/dev/k8s-cluster/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}
terraform {
  source = "../../../../../providers/aws/k8s-cluster"
}
inputs = {
  "name": "aws-dev-k8s",
  "region": "us-east-1",
  "vpc_id": "REPLACE",
  "subnet_ids": [
    "REPLACE1",
    "REPLACE2"
  ]
}