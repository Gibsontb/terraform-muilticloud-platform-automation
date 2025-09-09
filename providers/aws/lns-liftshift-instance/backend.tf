# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/lns-liftshift-instance/backend.tf
# Version: 1.8
# Date: 2025-08-30
# ============================================================
terraform {
  backend "s3" {
    bucket         = "tg-terraform-state"
    key            = "aws/lns-liftshift-instance/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}