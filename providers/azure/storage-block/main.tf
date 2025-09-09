# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-block/main.tf
# Version: 4.4
# Date: 2025-09-05
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "disk" {
  source = "../../modules/storage/block/azure-disk"
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  sku = var.sku
  size_gb = var.size_gb
  labels = module.tags.tags
}
output "disk_id" { value = module.disk.disk_id }