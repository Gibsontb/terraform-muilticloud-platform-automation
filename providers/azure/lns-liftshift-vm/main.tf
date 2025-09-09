# ============================================================
# Author: TGibson
# File: providers/azure/lns-liftshift-vm/main.tf
# Repo: multicloud-terraform-platform
# Version: 1.8
# Date: 2025-08-19
# ============================================================

terraform {
 required_providers { azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" } }
}
provider "azurerm" { features {} }

module "vnet" {
 source = "../../../modules/network/azure-vnet"
 name = var.name
 location = var.location
 address_space = [var.address_space]
 subnets = [
 { name = "edge", address_prefix = var.subnet_edge },
 { name = "app", address_prefix = var.subnet_app },
 ]
}

module "vm" {
 source = "../../../modules/compute/azure-vm"
 name = "${var.name}-app01"
 location = var.location
 resource_group_name = module.vnet.rg_name
 subnet_id = module.vnet.subnet_ids["app"]
 vm_size = var.vm_size
 admin_username = var.admin_username
 ssh_public_key = var.ssh_public_key
 os_publisher = "Canonical"
 os_offer = "0001-com-ubuntu-server-jammy"
 os_sku = "22_04-lts"
 os_version = "latest"
}