# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/azure-log-analytics/main.tf
# Version: 4.8
# Date: 2025-08-18
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
resource "azurerm_log_analytics_workspace" "law" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}
output "workspace_id" { value = azurerm_log_analytics_workspace.law.id }