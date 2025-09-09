# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/prod/storage-object/terragrunt.hcl
# Version: 8.4
# Date: 2025-08-13
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/prod/storage-object/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-object" }
inputs = {
  "name": "azure-prod-object",
  "location": "eastus",
  "account_name": "storprod001",
  "container": "data"
}