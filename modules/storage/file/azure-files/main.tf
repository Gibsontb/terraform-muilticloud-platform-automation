# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/azure-files/main.tf
# Version: 7.0
# Date: 2025-08-26
# ============================================================
resource "azurerm_resource_group" "rg" {
  name     = "${var.name}-rg"
  location = var.location
  tags     = var.labels
}

resource "azurerm_storage_account" "sa" {
  name                     = var.account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = var.replication
  min_tls_version          = "TLS1_2"
  enable_https_traffic_only = true
  tags = var.labels
}

resource "azurerm_storage_share" "share" {
  name                 = var.share_name
  storage_account_name = azurerm_storage_account.sa.name
  quota                = var.quota_gb
}

output "share_name" { value = azurerm_storage_share.share.name }
output "account_name" { value = azurerm_storage_account.sa.name }