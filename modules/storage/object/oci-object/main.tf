# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/oci-object/main.tf
# Version: 1.6
# Date: 2025-08-12
# ============================================================
data "oci_objectstorage_namespace" "ns" { compartment_id = var.compartment_ocid }

resource "oci_objectstorage_bucket" "b" {
  name          = var.name
  compartment_id= var.compartment_ocid
  namespace     = data.oci_objectstorage_namespace.ns.namespace
  storage_tier  = "Standard"
  access_type   = "NoPublicAccess"
  versioning    = "Enabled"
  freeform_tags = var.labels
}

output "bucket" { value = oci_objectstorage_bucket.b.name }