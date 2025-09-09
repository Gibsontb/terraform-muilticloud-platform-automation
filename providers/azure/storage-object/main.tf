# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-object/main.tf
# Version: 5.6
# Date: 2025-08-30
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "blob" {
  source       = "../../modules/storage/object/azure-blob"
  name         = var.name
  location     = var.location
  account_name = var.account_name
  container    = var.container
  account_tier = var.account_tier
  replication  = var.replication
  versioning   = var.versioning
  retention_days = var.retention_days
  labels       = module.tags.tags
}
output "account_name" { value = module.blob.account_name }
output "container" { value = module.blob.container }