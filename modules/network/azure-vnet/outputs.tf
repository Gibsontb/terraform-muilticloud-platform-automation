# ============================================================
# Author: TGibson
# File: modules/network/azure-vnet/outputs.tf
# Repo: multicloud-terraform-platform
# Version: 6.4
# Date: 2025-09-09
# ============================================================

output "rg_id" { value = azurerm_resource_group.rg.id }
output "rg_name" { value = azurerm_resource_group.rg.name }
output "subnet_ids"{ value = { for k, s in azurerm_subnet.subnets : k => s.id } }