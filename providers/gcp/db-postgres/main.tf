# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/db-postgres/main.tf
# Version: 7.0
# Date: 2025-08-23
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project; region = var.region }
module "db" {
  source = "../../modules/db/gcp-cloud-sql-postgres"
  name   = var.name
  project = var.project
  region  = var.region
  tier    = var.tier
}
output "connection_name" { value = module.db.connection_name }