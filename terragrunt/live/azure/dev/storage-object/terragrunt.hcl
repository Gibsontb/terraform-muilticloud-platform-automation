# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/dev/storage-object/terragrunt.hcl
# Version: 7.0
# Date: 2025-08-20
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/dev/storage-object/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-object" }
inputs = {
  "name": "azure-dev-object",
  "location": "eastus",
  "account_name": "stordev001",
  "container": "data"
}