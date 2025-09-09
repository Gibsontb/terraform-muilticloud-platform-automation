# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/stage/storage-block/terragrunt.hcl
# Version: 5.2
# Date: 2025-08-29
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/stage/storage-block/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-block" }
inputs = {
  "name": "aws-stage-block",
  "region": "us-east-1",
  "az": "us-east-1a",
  "size_gb": 100
}