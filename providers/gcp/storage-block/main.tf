# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-block/main.tf
# Version: 4.2
# Date: 2025-08-26
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "pd" {
  source = "../../modules/storage/block/gcp-pd"
  name = var.name
  zone = var.zone
  type = var.type
  size_gb = var.size_gb
  labels = module.tags.labels
}
output "disk_id" { value = module.pd.disk_id }