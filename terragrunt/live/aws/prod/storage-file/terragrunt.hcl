# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/prod/storage-file/terragrunt.hcl
# Version: 4.0
# Date: 2025-09-04
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/prod/storage-file/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-file" }
inputs = {
  "name": "aws-prod-file",
  "region": "us-east-1",
  "vpc_id": "REPLACE",
  "subnet_ids": [
    "REPLACE1",
    "REPLACE2"
  ]
}