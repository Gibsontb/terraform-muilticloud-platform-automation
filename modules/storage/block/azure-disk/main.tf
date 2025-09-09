# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/azure-disk/main.tf
# Version: 5.4
# Date: 2025-09-03
# ============================================================
resource "azurerm_managed_disk" "disk" {
  name                 = var.name
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = var.sku
  create_option        = "Empty"
  disk_size_gb         = var.size_gb
  tags = var.labels
}
output "disk_id" { value = azurerm_managed_disk.disk.id }