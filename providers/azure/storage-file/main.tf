# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-file/main.tf
# Version: 5.0
# Date: 2025-09-02
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "files" {
  source = "../../modules/storage/file/azure-files"
  name = var.name
  location = var.location
  account_name = var.account_name
  replication = var.replication
  share_name = var.share_name
  quota_gb = var.quota_gb
  labels = module.tags.tags
}
output "share_name" { value = module.files.share_name }
output "account_name" { value = module.files.account_name }