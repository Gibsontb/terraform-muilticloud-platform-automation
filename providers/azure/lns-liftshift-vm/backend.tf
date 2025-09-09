# ============================================================
# Author: TGibson
# File: providers/azure/lns-liftshift-vm/backend.tf
# Repo: multicloud-terraform-platform
# Version: 1.6
# Date: 2025-08-20
# ============================================================

terraform {
 backend "azurerm" {
 resource_group_name = "rg-terraform"
 storage_account_name = "tfstateacct123"
 container_name = "tfstate"
 key = "azure/lns-liftshift-vm/terraform.tfstate"
 }
}