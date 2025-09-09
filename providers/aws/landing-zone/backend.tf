# ============================================================
# Author: TGibson
# File: providers/aws/landing-zone/backend.tf
# Repo: multicloud-terraform-platform
# Version: 8.0
# Date: 2025-09-09
# ============================================================

terraform {
 backend "s3" {
 bucket = "tg-terraform-state"
 key = "aws/landing-zone/terraform.tfstate"
 region = "us-east-1"
 dynamodb_table = "tg-terraform-locks"
 encrypt = true
 }
}