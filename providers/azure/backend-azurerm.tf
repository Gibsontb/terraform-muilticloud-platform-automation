# ============================================================
# Author: TGibson
# File: providers/azure/backend-azurerm.tf.template
# Repo: multicloud-terraform-platform
# Version: 5.6
# Date: 2025-08-11
# ============================================================

terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/landing-zone/terraform.tfstate"
  }
}