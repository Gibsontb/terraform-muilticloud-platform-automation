# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/dev/storage-block/terragrunt.hcl
# Version: 6.6
# Date: 2025-08-22
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/dev/storage-block/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-block" }
inputs = {
  "name": "azure-dev-block",
  "location": "eastus",
  "resource_group_name": "rg-dev",
  "size_gb": 128
}