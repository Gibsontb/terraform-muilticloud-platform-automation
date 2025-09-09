# ============================================================
# Author: TGibson
# File: modules/security/azure-rbac-baseline/main.tf
# Repo: multicloud-terraform-platform
# Version: 2.2
# Date: 2025-08-20
# ============================================================

resource "azurerm_role_assignment" "reader" {
 scope = var.scope_id
 role_definition_name = "Reader"
 principal_id = var.principal_object_id
}