# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/replication-blob/main.tf
# Version: 3.8
# Date: 2025-09-08
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "orp" {
  source = "../../modules/replication/azure-blob-orp"
  name = var.name
  source_account_id = var.source_account_id
  dest_account_id   = var.dest_account_id
  rules = var.rules
}