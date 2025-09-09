# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/db-autonomous/main.tf
# Version: 6.8
# Date: 2025-08-13
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
module "db" {
  source = "../../modules/db/oci-autonomous"
  display_name = var.display_name
  compartment_ocid = var.compartment_ocid
  cpu_core_count = var.cpu_core_count
  data_storage_size_in_tbs = var.data_storage_size_in_tbs
  db_workload = var.db_workload
}
output "id" { value = module.db.id }