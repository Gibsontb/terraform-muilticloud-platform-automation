# ============================================================
# Author: TGibson
# File: providers/aws/lns-liftshift-ec2/backend.tf
# Repo: multicloud-terraform-platform
# Version: 1.0
# Date: 2025-09-03
# ============================================================

terraform {
 backend "s3" {
 bucket = "tg-terraform-state"
 key = "aws/lns-liftshift-ec2/terraform.tfstate"
 region = "us-east-1"
 dynamodb_table = "tg-terraform-locks"
 encrypt = true
 }
}