# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/storage-block/terragrunt.hcl
# Version: 1.2
# Date: 2025-09-07
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/stage/storage-block/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-block" }
inputs = {
  "name": "azure-stage-block",
  "location": "eastus",
  "resource_group_name": "rg-stage",
  "size_gb": 128
}