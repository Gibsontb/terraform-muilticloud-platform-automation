# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/gcp-gcs/main.tf
# Version: 1.2
# Date: 2025-08-14
# ============================================================
resource "google_storage_bucket" "b" {
  name                        = var.name
  location                    = var.location
  project                     = var.project
  uniform_bucket_level_access = true

  versioning { enabled = var.versioning }
  lifecycle_rule {
    action { type = "Delete" }
    condition { num_newer_versions = var.lifecycle_newer_versions }
  }
  labels = var.labels
}

output "bucket" { value = google_storage_bucket.b.name }