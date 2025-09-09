# ============================================================
# Author: TGibson
# File: modules/storage/oci-objectstorage/main.tf
# Repo: multicloud-terraform-platform
# Version: 2.0
# Date: 2025-09-09
# ============================================================

data "oci_objectstorage_namespace" "ns" {
 compartment_id = var.tenancy_ocid
}
resource "oci_objectstorage_bucket" "bucket" {
 compartment_id = var.compartment_ocid
 name = var.name
 namespace = data.oci_objectstorage_namespace.ns.namespace
 storage_tier = "Standard"
}
output "bucket_name" { value = oci_objectstorage_bucket.bucket.name }