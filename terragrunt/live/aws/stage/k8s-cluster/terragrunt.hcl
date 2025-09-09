# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/k8s-cluster/terragrunt.hcl
# Version: 4.4
# Date: 2025-09-02
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    bucket         = "tg-terraform-state"
    key            = "aws/stage/k8s-cluster/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}
terraform {
  source = "../../../../../providers/aws/k8s-cluster"
}
inputs = {
  "name": "aws-stage-k8s",
  "region": "us-east-1",
  "vpc_id": "REPLACE",
  "subnet_ids": [
    "REPLACE1",
    "REPLACE2"
  ]
}