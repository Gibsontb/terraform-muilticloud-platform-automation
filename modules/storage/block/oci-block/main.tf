# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/oci-block/main.tf
# Version: 6.2
# Date: 2025-08-30
# ============================================================
resource "oci_core_volume" "vol" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = var.name
  size_in_gbs         = var.size_gb
  freeform_tags       = var.labels
}
output "volume_id" { value = oci_core_volume.vol.id }