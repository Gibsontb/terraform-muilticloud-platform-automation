# ============================================================
# Author: TGibson
# File: modules/compute/azure-vm/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.2
# Date: 2025-08-12
# ============================================================

resource "azurerm_network_interface" "nic" {
  tags = var.labels
 name = "${var.name}-nic"
 location = var.location
 resource_group_name = var.resource_group_name
 ip_configuration {
 name = "internal"
 subnet_id = var.subnet_id
 private_ip_address_allocation = "Dynamic"
 }
}

resource "azurerm_linux_virtual_machine" "vm" {
 name = var.name
 location = var.location
 resource_group_name = var.resource_group_name
 size = var.vm_size
 admin_username = var.admin_username
 network_interface_ids = [azurerm_network_interface.nic.id]
 admin_ssh_key {
 username = var.admin_username
 public_key = var.ssh_public_key
 }
 source_image_reference {
 publisher = var.os_publisher
 offer = var.os_offer
 sku = var.os_sku
 version = var.os_version
 }
 os_disk {
 caching = "ReadWrite"
 storage_account_type = "Premium_LRS"
 disk_size_gb = 50
 }
}

output "vm_id" { value = azurerm_linux_virtual_machine.vm.id }
output "private_ip"{ value = azurerm_network_interface.nic.private_ip_address }