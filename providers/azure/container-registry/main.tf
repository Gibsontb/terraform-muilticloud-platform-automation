# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/container-registry/main.tf
# Version: 6.0
# Date: 2025-09-08
# ============================================================
terraform { required_providers { azurerm = { source = "hashicorp/azurerm" } } }
provider "azurerm" { features {} }
module "acr" { source = "../../modules/container/azure-acr" name = var.name resource_group_name = var.resource_group_name location = var.location }
output "login_server" { value = module.acr.login_server }