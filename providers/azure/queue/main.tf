# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/queue/main.tf
# Version: 3.2
# Date: 2025-08-12
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "q" {
  source = "../../modules/queue/azure-servicebus"
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  sku = var.sku
  queue_name = var.queue_name
}
output "namespace_name" { value = module.q.namespace_name }
output "queue_name"     { value = module.q.queue_name }