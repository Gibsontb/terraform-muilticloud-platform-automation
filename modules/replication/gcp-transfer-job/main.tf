# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/replication/gcp-transfer-job/main.tf
# Version: 1.4
# Date: 2025-08-24
# ============================================================
variable "name" { type = string }
variable "project" { type = string }
variable "schedule_start_date" { type = string } # YYYY-MM-DD
variable "source_bucket" { type = string }
variable "dest_bucket"   { type = string }

resource "google_storage_transfer_job" "job" {
  description = var.name
  project     = var.project
  schedule {
    schedule_start_date { year = tonumber(split("-", var.schedule_start_date)[0])
                          month = tonumber(split("-", var.schedule_start_date)[1])
                          day = tonumber(split("-", var.schedule_start_date)[2]) }
    repeat_interval = "86400s"
  }
  transfer_spec {
    gcs_data_source { bucket_name = var.source_bucket }
    gcs_data_sink   { bucket_name = var.dest_bucket }
    object_conditions { }
    transfer_options { delete_objects_unique_in_sink = false }
  }
}

output "job_name" { value = google_storage_transfer_job.job.name }