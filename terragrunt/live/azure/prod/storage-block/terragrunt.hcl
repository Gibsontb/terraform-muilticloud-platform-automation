# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/prod/storage-block/terragrunt.hcl
# Version: 8.0
# Date: 2025-08-15
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/prod/storage-block/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-block" }
inputs = {
  "name": "azure-prod-block",
  "location": "eastus",
  "resource_group_name": "rg-prod",
  "size_gb": 128
}