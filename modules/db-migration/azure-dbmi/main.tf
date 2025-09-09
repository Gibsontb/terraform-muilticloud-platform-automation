# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db-migration/azure-dbmi/main.tf
# Version: 3.0
# Date: 2025-08-27
# ============================================================

variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
resource "azurerm_data_migration_service" "svc" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "Basic_1vCore"  # adjustable
  virtual_subnet_id   = null            # fill in to use private networking
}
output "id" { value = azurerm_data_migration_service.svc.id }