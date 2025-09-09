# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/replication-object/main.tf
# Version: 3.4
# Date: 2025-08-22
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "crr" {
  source = "../../modules/replication/aws-s3-crr"
  source_bucket = var.source_bucket
  dest_bucket_arn = var.dest_bucket_arn
  role_arn = var.role_arn
  prefix = var.prefix
}