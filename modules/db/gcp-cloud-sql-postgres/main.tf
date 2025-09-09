# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db/gcp-cloud-sql-postgres/main.tf
# Version: 2.4
# Date: 2025-08-30
# ============================================================
variable "name" { type = string }
variable "project" { type = string }
variable "region" { type = string }
variable "tier" { type = string, default = "db-custom-2-7680" }

resource "google_sql_database_instance" "pg" {
  name = var.name
  project = var.project
  region = var.region
  database_version = "POSTGRES_15"
  settings { tier = var.tier }
}

output "connection_name" { value = google_sql_database_instance.pg.connection_name }