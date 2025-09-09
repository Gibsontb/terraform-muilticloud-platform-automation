
# ============================================================
# Author: TGibson
# File: bootstrap/gcp/state/main.tf
# Repo: multicloud-terraform-platform
# Version: 6.2
# Date: 2025-09-02
# ============================================================

terraform {
  required_version = ">= 1.7"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 5.0" }
  }
}

provider "google" {
  project = var.project
  region  = var.region
}

resource "google_storage_bucket" "state" {
  name          = var.bucket
  location      = var.location
  force_destroy = false
  uniform_bucket_level_access = true
  versioning { enabled = true }
}

output "bucket"   { value = google_storage_bucket.state.name }
output "location" { value = google_storage_bucket.state.location }