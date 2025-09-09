# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-object/main.tf
# Version: 5.4
# Date: 2025-08-20
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "bucket" {
  source = "../../modules/storage/object/gcp-gcs"
  name = var.name
  project = var.project
  location = var.location
  versioning = var.versioning
  lifecycle_newer_versions = var.lifecycle_newer_versions
  labels = module.tags.labels
}
output "bucket" { value = module.bucket.bucket }