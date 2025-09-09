# ============================================================
# Author: TGibson
# File: modules/compute/gcp-vm/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.6
# Date: 2025-09-09
# ============================================================

resource "google_compute_instance" "vm" {
  labels = var.labels
 name = var.name
 machine_type = var.machine_type
 zone = var.zone
 boot_disk {
 initialize_params {
 image = var.image_self_link
 size = var.disk_size_gb
 }
 }
 network_interface {
 subnetwork = var.subnet
 }
}

output "instance_self_link" { value = google_compute_instance.vm.self_link }
output "private_ip" { value = google_compute_instance.vm.network_interface[0].network_ip }