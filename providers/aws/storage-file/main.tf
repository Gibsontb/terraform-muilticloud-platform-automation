# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-file/main.tf
# Version: 4.6
# Date: 2025-08-16
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "efs" {
  source = "../../modules/storage/file/aws-efs"
  name = var.name
  vpc_id = var.vpc_id
  subnet_ids = var.subnet_ids
  allowed_cidrs = var.allowed_cidrs
  labels = module.tags.tags
}
output "file_system_id" { value = module.efs.file_system_id }