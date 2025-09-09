# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/oci-log-group/main.tf
# Version: 5.6
# Date: 2025-08-14
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
variable "compartment_ocid" { type = string }
variable "display_name" { type = string }
resource "oci_logging_log_group" "lg" {
  compartment_id = var.compartment_ocid
  display_name   = var.display_name
}
output "log_group_id" { value = oci_logging_log_group.lg.id }