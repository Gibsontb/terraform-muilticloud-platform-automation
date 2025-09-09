# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: policy/terraform/enforce_cmek.rego
# Version: 4.2
# Date: 2025-08-29
# ============================================================
package terraform.enforce_cmek

# Enforce customer-managed keys (CMEK) where supported in common resources.

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "google_storage_bucket"
  # Require KMS key reference
  not r.change.after.encryption
  msg := sprintf("GCS bucket %s must specify CMEK (encryption.kms_key_name)", [r.address])
}

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "azurerm_storage_account"
  not has_cmk(r.change.after)
  msg := sprintf("Azure storage %s must specify CMK (key_vault_key_id)", [r.address])
}

has_cmk(obj) {
  obj.encryption.key_vault_key_id
}