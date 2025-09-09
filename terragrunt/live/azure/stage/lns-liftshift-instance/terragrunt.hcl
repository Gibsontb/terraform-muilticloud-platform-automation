# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/lns-liftshift-instance/terragrunt.hcl
# Version: 9.0
# Date: 2025-09-09
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/stage/lns-liftshift-instance/terraform.tfstate"
  }
}
    terraform {
      source = "../../../../../providers/azure/lns-liftshift-instance"
    }
    inputs = {
  "name": "lns-az-inst",
  "location": "eastus",
  "address_space": "10.8.0.0/16",
  "subnet_edge": "10.8.0.0/24",
  "subnet_app": "10.8.1.0/24",
  "vm_size": "Standard_D4s_v5",
  "admin_username": "ubuntu",
  "ssh_public_key": "ssh-rsa REPLACE_WITH_YOUR_KEY"
}