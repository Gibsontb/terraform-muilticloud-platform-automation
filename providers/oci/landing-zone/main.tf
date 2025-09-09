# ============================================================
# Author: TGibson
# File: providers/oci/landing-zone/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.4
# Date: 2025-09-04
# ============================================================

terraform {
 required_version = ">= 1.7"
 required_providers {
 oci = { source = "oracle/oci", version = "~> 6.0" }
 }
}

provider "oci" {
 region = var.region
 tenancy_ocid = var.tenancy_ocid
 user_ocid = var.user_ocid
 fingerprint = var.fingerprint
 private_key_path = var.private_key_path
}

module "vcn" {
 source = "../../../modules/network/oci-vcn"
 compartment_ocid = var.compartment_ocid
 name = var.name
 cidr_block = var.cidr_block
}