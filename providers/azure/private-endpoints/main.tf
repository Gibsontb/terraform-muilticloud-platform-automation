# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/private-endpoints/main.tf
# Version: 2.6
# Date: 2025-08-15
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }
module "pe" {
  source     = "../../modules/private/azure-private-endpoints"
  name       = var.name
  resource_id= var.resource_id
  subnet_id  = var.subnet_id
  location   = var.location
  group_ids  = var.group_ids
  labels     = module.tags.tags
}
output "private_endpoint_id" { value = module.pe.private_endpoint_id }