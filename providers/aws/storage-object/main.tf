# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-object/main.tf
# Version: 5.2
# Date: 2025-08-13
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }

module "tags" {
  source = "../../modules/standards/tags"
  org = var.org; env = var.env; app = var.app
}

module "bucket" {
  source = "../../modules/storage/object/aws-s3"
  name   = var.name
  versioning = var.versioning
  force_destroy = var.force_destroy
  lifecycle_days = var.lifecycle_days
  kms_key_id = var.kms_key_id
  labels = module.tags.tags
}

output "bucket" { value = module.bucket.bucket }