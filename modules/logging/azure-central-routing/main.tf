# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/azure-central-routing/main.tf
# Version: 4.6
# Date: 2025-08-19
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }

variable "target_resource_id" { type = string }     # resource to attach diagnostics to
variable "law_workspace_id"   { type = string }     # /subscriptions/.../resourceGroups/.../providers/Microsoft.OperationalInsights/workspaces/<name>

resource "azurerm_monitor_diagnostic_setting" "diag" {
  name                       = "to-central-law"
  target_resource_id         = var.target_resource_id
  log_analytics_workspace_id = var.law_workspace_id

  enabled_log { category = "AuditEvent" }
  metric {
    category = "AllMetrics"
    enabled  = true
  }
}