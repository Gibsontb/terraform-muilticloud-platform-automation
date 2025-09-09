# ============================================================
# Author: TGibson
# File: providers/aws/backend-s3.tf.template
# Repo: multicloud-terraform-platform
# Version: 5.0
# Date: 2025-08-25
# ============================================================

terraform {
  backend "s3" {
    bucket         = "tg-terraform-state"
    key            = "aws/landing-zone/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}