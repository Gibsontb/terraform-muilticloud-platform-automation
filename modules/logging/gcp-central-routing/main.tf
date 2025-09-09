# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/gcp-central-routing/main.tf
# Version: 5.0
# Date: 2025-08-17
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" {}

variable "source_project" { type = string }
variable "central_bucket" { type = string }  # projects/<central-project>/buckets/<bucket>

resource "google_logging_project_sink" "agg" {
  name        = "to-central"
  project     = var.source_project
  destination = "storage.googleapis.com/${var.central_bucket}"
  include_children = true
}

output "writer_identity" { value = google_logging_project_sink.agg.writer_identity }