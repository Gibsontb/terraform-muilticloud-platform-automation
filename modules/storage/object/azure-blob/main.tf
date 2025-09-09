# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/azure-blob/main.tf
# Version: 9.0
# Date: 2025-08-16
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
  account_tier             = var.account_tier
  account_replication_type = var.replication
  min_tls_version          = "TLS1_2"
  allow_blob_public_access = false
  enable_https_traffic_only = true
  tags = var.labels

  blob_properties {
    versioning_enabled = var.versioning
    change_feed_enabled = false
    delete_retention_policy { days = var.retention_days }
    container_delete_retention_policy { days = var.retention_days }
  }
}

resource "azurerm_storage_container" "c" {
  name                  = var.container
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "private"
}

output "account_name" { value = azurerm_storage_account.sa.name }
output "container"    { value = azurerm_storage_container.c.name }