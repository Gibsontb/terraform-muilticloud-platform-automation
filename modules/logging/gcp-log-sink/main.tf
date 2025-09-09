# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/gcp-log-sink/main.tf
# Version: 5.2
# Date: 2025-08-16
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" {}
variable "project" { type = string }
variable "bucket_name" { type = string }
resource "google_storage_bucket" "b" { name = var.bucket_name location = "US" uniform_bucket_level_access = true }
resource "google_logging_project_sink" "sink" {
  name        = "project-logs-sink"
  destination = "storage.googleapis.com/${google_storage_bucket.b.name}"
  project     = var.project
  include_children = true
}
output "bucket" { value = google_storage_bucket.b.name }