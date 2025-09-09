# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/container/azure-acr/main.tf
# Version: 1.4
# Date: 2025-09-04
# ============================================================

variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
resource "azurerm_container_registry" "acr" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Basic"
  admin_enabled       = true
}
output "login_server" { value = azurerm_container_registry.acr.login_server }