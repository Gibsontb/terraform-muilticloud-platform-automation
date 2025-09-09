# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/prod/k8s-cluster/terragrunt.hcl
# Version: 7.2
# Date: 2025-08-19
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/prod/k8s-cluster/terraform.tfstate"
  }
}
terraform {
  source = "../../../../../providers/azure/k8s-cluster"
}
inputs = {
  "name": "azure-prod-k8s",
  "location": "eastus",
  "subnet_id": "REPLACE"
}