# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-file/main.tf
# Version: 4.8
# Date: 2025-08-23
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "filestore" {
  source = "../../modules/storage/file/gcp-filestore"
  name = var.name
  zone = var.zone
  network = var.network
  reserved_ip_range = var.reserved_ip_range
  capacity_gb = var.capacity_gb
  tier = var.tier
  labels = module.tags.labels
}
output "ip_addresses" { value = module.filestore.ip_addresses }