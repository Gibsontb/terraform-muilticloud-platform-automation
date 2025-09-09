# ============================================================
# Author: TGibson
# File: providers/azure/landing-zone/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.8
# Date: 2025-08-25
# ============================================================

terraform {
 required_version = ">= 1.7"
 required_providers {
 azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
 }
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

module "rbac" {
 source = "../../../modules/security/azure-rbac-baseline"
 name = var.name
 scope_id = module.vnet.rg_id
}