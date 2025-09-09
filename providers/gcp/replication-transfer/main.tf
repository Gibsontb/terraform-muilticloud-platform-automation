# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/replication-transfer/main.tf
# Version: 3.6
# Date: 2025-08-29
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }
module "transfer" {
  source = "../../modules/replication/gcp-transfer-job"
  name = var.name
  project = var.project
  schedule_start_date = var.schedule_start_date
  source_bucket = var.source_bucket
  dest_bucket = var.dest_bucket
}