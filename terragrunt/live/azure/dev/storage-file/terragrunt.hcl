# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/dev/storage-file/terragrunt.hcl
# Version: 6.8
# Date: 2025-08-21
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/dev/storage-file/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-file" }
inputs = {
  "name": "azure-dev-file",
  "location": "eastus",
  "account_name": "filesdev001",
  "share_name": "share"
}