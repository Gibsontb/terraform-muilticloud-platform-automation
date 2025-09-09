# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-block/main.tf
# Version: 4.0
# Date: 2025-08-19
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "ebs" {
  source = "../../modules/storage/block/aws-ebs"
  name = var.name
  az   = var.az
  size_gb = var.size_gb
  type = var.type
  labels = module.tags.tags
}
output "volume_id" { value = module.ebs.volume_id }