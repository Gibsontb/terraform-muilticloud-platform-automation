# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/db-autonomous/variables.tf
# Version: 7.0
# Date: 2025-08-12
# ============================================================
variable "display_name" { type = string }
variable "compartment_ocid" { type = string }
variable "cpu_core_count" { type = number, default = 2 }
variable "data_storage_size_in_tbs" { type = number, default = 1 }
variable "db_workload" { type = string, default = "OLTP" }