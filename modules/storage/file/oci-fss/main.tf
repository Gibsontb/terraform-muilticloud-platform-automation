# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/oci-fss/main.tf
# Version: 7.8
# Date: 2025-08-22
# ============================================================
resource "oci_file_storage_file_system" "fs" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  display_name        = var.name
  freeform_tags       = var.labels
}

resource "oci_file_storage_mount_target" "mt" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_ocid
  subnet_id           = var.subnet_ocid
  display_name        = "${var.name}-mt"
  freeform_tags       = var.labels
}

resource "oci_file_storage_export" "exp" {
  export_set_id = oci_file_storage_mount_target.mt.export_set_id
  file_system_id = oci_file_storage_file_system.fs.id
  path = "/"
  export_options { source = "0.0.0.0/0" access = "READ_WRITE" }
}

output "mount_target_id" { value = oci_file_storage_mount_target.mt.id }
output "file_system_id"  { value = oci_file_storage_file_system.fs.id }