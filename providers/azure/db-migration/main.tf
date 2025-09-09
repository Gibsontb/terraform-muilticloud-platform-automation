# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/db-migration/main.tf
# Version: 6.6
# Date: 2025-09-05
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "dbmi" { source = "../../modules/db-migration/azure-dbmi" name = var.name location = var.location resource_group_name = var.resource_group_name }
output "id" { value = module.dbmi.id }