# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/dev/storage-object/terragrunt.hcl
# Version: 2.8
# Date: 2025-08-11
# ============================================================
remote_state {
  backend  = "s3"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", key = "aws/dev/storage-object/terraform.tfstate", region = "us-east-1", dynamodb_table = "tg-terraform-locks", encrypt = true }
}
terraform { source = "../../../../../providers/aws/storage-object" }
inputs = {
  "name": "aws-dev-object",
  "region": "us-east-1"
}