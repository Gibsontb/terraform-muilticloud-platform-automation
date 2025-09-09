# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/azure/stage/storage-file/terragrunt.hcl
# Version: 1.4
# Date: 2025-09-06
# ============================================================
remote_state {
  backend  = "azurerm"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { resource_group_name = "rg-terraform", storage_account_name = "tfstateacct123", container_name = "tfstate", key = "azure/stage/storage-file/terraform.tfstate" }
}
terraform { source = "../../../../../providers/azure/storage-file" }
inputs = {
  "name": "azure-stage-file",
  "location": "eastus",
  "account_name": "filesstage001",
  "share_name": "share"
}