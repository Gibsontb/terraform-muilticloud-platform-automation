# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/prod/storage-file/terragrunt.hcl
# Version: 8.2
# Date: 2025-08-14
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/prod/storage-file/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-file" }
inputs = {
  "name": "azure-prod-file",
  "location": "eastus",
  "account_name": "filesprod001",
  "share_name": "share"
}