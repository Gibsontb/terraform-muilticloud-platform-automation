# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/storage-object/terragrunt.hcl
# Version: 1.6
# Date: 2025-09-05
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/stage/storage-object/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-object" }
inputs = {
  "name": "azure-stage-object",
  "location": "eastus",
  "account_name": "storstage001",
  "container": "data"
}