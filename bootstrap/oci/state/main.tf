
# ============================================================
# Author: TGibson
# File: bootstrap/oci/state/main.tf
# Repo: multicloud-terraform-platform
# Version: 7.0
# Date: 2025-08-29
# ============================================================

terraform {
  required_version = ">= 1.7"
  required_providers {
    oci = { source = "oracle/oci", version = "~> 6.0" }
  }
}

provider "oci" {
  region           = var.region
  tenancy_ocid     = var.tenancy_ocid
  user_ocid        = var.user_ocid
  fingerprint      = var.fingerprint
  private_key_path = var.private_key_path
}

data "oci_objectstorage_namespace" "ns" {
  compartment_id = var.tenancy_ocid
}

resource "oci_objectstorage_bucket" "bucket" {
  compartment_id = var.compartment_ocid
  name           = var.bucket_name
  namespace      = data.oci_objectstorage_namespace.ns.namespace
  storage_tier   = "Standard"
  versioning     = "Enabled"
}

output "namespace"  { value = data.oci_objectstorage_namespace.ns.namespace }
output "bucket"     { value = oci_objectstorage_bucket.bucket.name }