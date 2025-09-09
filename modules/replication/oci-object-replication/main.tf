# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/replication/oci-object-replication/main.tf
# Version: 1.6
# Date: 2025-08-23
# ============================================================
variable "bucket"           { type = string }
variable "compartment_ocid" { type = string }
variable "namespace"        { type = string }
variable "destination_region" { type = string }
variable "destination_bucket" { type = string }

resource "oci_objectstorage_replication_policy" "policy" {
  bucket             = var.bucket
  compartment_id     = var.compartment_ocid
  namespace          = var.namespace
  name               = "crr"
  destination_region = var.destination_region
  destination_bucket = var.destination_bucket
}