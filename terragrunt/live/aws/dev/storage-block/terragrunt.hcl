# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/dev/storage-block/terragrunt.hcl
# Version: 2.4
# Date: 2025-08-13
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/dev/storage-block/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-block" }
inputs = {
  "name": "aws-dev-block",
  "region": "us-east-1",
  "az": "us-east-1a",
  "size_gb": 100
}