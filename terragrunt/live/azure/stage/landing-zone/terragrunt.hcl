# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/landing-zone/terragrunt.hcl
# Version: 8.8
# Date: 2025-08-11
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
    key                  = "azure/stage/landing-zone/terraform.tfstate"
  }
}

terraform {
  source = "../../../../../providers/azure/landing-zone"
}

inputs =   {"name": "tg-az-lz-stg", "location": "eastus", "address_space": "10.12.0.0/16", "subnet_edge": "10.12.0.0/24", "subnet_app": "10.12.1.0/24"}