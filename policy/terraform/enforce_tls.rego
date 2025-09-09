# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: policy/terraform/enforce_tls.rego
# Version: 4.4
# Date: 2025-08-28
# ============================================================
package terraform.enforce_tls

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "azurerm_storage_account"
  is_true(r.change.after.enable_https_traffic_only) == false
  msg := sprintf("Azure storage %s must enforce HTTPS only", [r.address])
}

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "aws_s3_bucket"
  is_true(r.change.after.force_destroy) == true  # example of catch; ensure TLS via bucket policy preferred
  msg := sprintf("S3 bucket %s must not disable protections (force_destroy true)", [r.address])
}
is_true(x) { x == true }