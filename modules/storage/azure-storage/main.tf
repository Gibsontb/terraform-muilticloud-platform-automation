# ============================================================
# Author: TGibson
# File: modules/storage/azure-storage/main.tf
# Repo: multicloud-terraform-platform
# Version: 4.6
# Date: 2025-09-07
# ============================================================

resource "azurerm_resource_group" "rg" {
 name = "${var.name}-rg"
 location = var.location
}
resource "azurerm_storage_account" "sa" {
 name = replace("${var.name}sa","-","")
 resource_group_name = azurerm_resource_group.rg.name
 location = var.location
 account_tier = "Standard"
 account_replication_type = "LRS"
}
resource "azurerm_storage_container" "state" {
 name = "tfstate"
 storage_account_name = azurerm_storage_account.sa.name
 container_access_type = "private"
}
output "storage_account_name" { value = azurerm_storage_account.sa.name }
output "container_name" { value = azurerm_storage_container.state.name }