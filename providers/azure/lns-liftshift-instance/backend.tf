# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/lns-liftshift-instance/backend.tf
# Version: 1.2
# Date: 2025-08-22
# ============================================================
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/lns-liftshift-instance/terraform.tfstate"
  }
}