# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/gcp-filestore/main.tf
# Version: 7.4
# Date: 2025-08-24
# ============================================================
resource "google_filestore_instance" "fs" {
  name = var.name
  tier = var.tier
  location = var.zone
  file_shares {
    capacity_gb = var.capacity_gb
    name        = "share1"
  }
  networks {
    network = var.network
    modes   = ["MODE_IPV4"]
    reserved_ip_range = var.reserved_ip_range
  }
  labels = var.labels
}
output "ip_addresses" { value = google_filestore_instance.fs.networks[0].ip_addresses }