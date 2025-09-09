# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/db-sql/main.tf
# Version: 7.2
# Date: 2025-09-02
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "db" {
  source = "../../modules/db/azure-sql"
  name = var.name
  location = var.location
  resource_group_name = var.resource_group_name
  administrator_login = var.administrator_login
  administrator_password = var.administrator_password
  sku_name = var.sku_name
}
output "server_fqdn" { value = module.db.server_fqdn }