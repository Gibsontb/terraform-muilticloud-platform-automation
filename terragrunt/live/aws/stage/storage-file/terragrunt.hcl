# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/storage-file/terragrunt.hcl
# Version: 5.4
# Date: 2025-08-28
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/stage/storage-file/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-file" }
inputs = {
  "name": "aws-stage-file",
  "region": "us-east-1",
  "vpc_id": "REPLACE",
  "subnet_ids": [
    "REPLACE1",
    "REPLACE2"
  ]
}