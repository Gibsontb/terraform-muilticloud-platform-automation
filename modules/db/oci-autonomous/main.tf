# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db/oci-autonomous/main.tf
# Version: 2.6
# Date: 2025-08-29
# ============================================================
variable "display_name" { type = string }
variable "compartment_ocid" { type = string }
variable "cpu_core_count" { type = number, default = 2 }
variable "data_storage_size_in_tbs" { type = number, default = 1 }
variable "db_workload" { type = string, default = "OLTP" }

resource "oci_database_autonomous_database" "adb" {
  compartment_id = var.compartment_ocid
  display_name   = var.display_name
  db_workload    = var.db_workload
  cpu_core_count = var.cpu_core_count
  data_storage_size_in_tbs = var.data_storage_size_in_tbs
  is_auto_scaling_enabled  = true
}

output "id" { value = oci_database_autonomous_database.adb.id }