# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/prod/landing-zone/terragrunt.hcl
# Version: 7.4
# Date: 2025-08-18
# ============================================================

remote_state {
  backend = "azurerm"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/prod/landing-zone/terraform.tfstate"
  }
}

terraform {
  source = "../../../../../providers/azure/landing-zone"
}

inputs =   {"name": "tg-az-lz-prd", "location": "eastus", "address_space": "10.22.0.0/16", "subnet_edge": "10.22.0.0/24", "subnet_app": "10.22.1.0/24"}