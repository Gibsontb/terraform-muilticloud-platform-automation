# ============================================================
# Author: TGibson
# File: providers/azure/landing-zone/backend.tf
# Repo: multicloud-terraform-platform
# Version: 8.6
# Date: 2025-08-26
# ============================================================

terraform {
 backend "azurerm" {
 resource_group_name = "rg-terraform"
 storage_account_name = "tfstateacct123"
 container_name = "tfstate"
 key = "azure/landing-zone/terraform.tfstate"
 }
}