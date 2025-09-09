# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/guardrails/azure-policy/main.tf
# Version: 3.4
# Date: 2025-08-25
# ============================================================
terraform { required_providers { azurerm={ source="hashicorp/azurerm" } } }
provider "azurerm" { features {} }
resource "azurerm_policy_definition" "deny_blob_public" { name="deny-blob-public" policy_type="Custom" mode="All" display_name="Deny Blob public access" policy_rule="{\"if\":{\"field\":\"type\",\"equals\":\"Microsoft.Storage/storageAccounts\"},\"then\":{\"effect\":\"deny\"}}" }