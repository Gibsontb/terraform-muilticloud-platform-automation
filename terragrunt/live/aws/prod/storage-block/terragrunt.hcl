# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/prod/storage-block/terragrunt.hcl
# Version: 3.8
# Date: 2025-09-05
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/prod/storage-block/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-block" }
inputs = {
  "name": "aws-prod-block",
  "region": "us-east-1",
  "az": "us-east-1a",
  "size_gb": 100
}