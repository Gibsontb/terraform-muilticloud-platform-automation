# ============================================================
# Author: TGibson
# File: modules/storage/gcp-gcs/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.2
# Date: 2025-08-20
# ============================================================
resource "google_storage_bucket" "this" { name = var.name }