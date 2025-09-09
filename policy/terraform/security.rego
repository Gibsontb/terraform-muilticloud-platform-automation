# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: policy/terraform/security.rego
# Version: 4.8
# Date: 2025-08-26
# ============================================================
package terraform.security

deny[msg] {
  input.resource_type == "aws_s3_bucket"
  not input.attributes.server_side_encryption_configuration
  msg := "S3 buckets must have SSE configured"
}

deny[msg] {
  input.resource_type == "azurerm_storage_account"
  input.attributes.allow_blob_public_access == true
  msg := "Azure Storage must not allow blob public access"
}

deny[msg] {
  input.resource_type == "google_storage_bucket"
  input.attributes.uniform_bucket_level_access != true
  msg := "GCS buckets must enable UBLA"
}