# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/k8s-cluster/terragrunt.hcl
# Version: 8.6
# Date: 2025-08-12
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = {
    resource_group_name  = "rg-terraform"
    storage_account_name = "tfstateacct123"
    container_name       = "tfstate"
    key                  = "azure/stage/k8s-cluster/terraform.tfstate"
  }
}
terraform {
  source = "../../../../../providers/azure/k8s-cluster"
}
inputs = {
  "name": "azure-stage-k8s",
  "location": "eastus",
  "subnet_id": "REPLACE"
}