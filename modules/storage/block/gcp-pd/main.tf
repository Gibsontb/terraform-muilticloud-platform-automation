# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/gcp-pd/main.tf
# Version: 5.8
# Date: 2025-09-01
# ============================================================
resource "google_compute_disk" "disk" {
  name  = var.name
  zone  = var.zone
  type  = var.type
  size  = var.size_gb
  labels = var.labels
}
output "disk_id" { value = google_compute_disk.disk.id }