# ============================================================
# Author: TGibson
# File: providers/oci/lns-liftshift-instance/main.tf
# Repo: multicloud-terraform-platform
# Version: 1.2
# Date: 2025-08-30
# ============================================================

terraform {
 required_providers { oci = { source = "oracle/oci", version = "~> 6.0" } }
}
provider "oci" { }

module "vcn" {
 source = "../../../modules/network/oci-vcn"
 compartment_ocid = var.compartment_ocid
 name = var.name
 cidr_block = var.cidr_block
}

module "instance" {
 source = "../../../modules/compute/oci-instance"
 compartment_ocid = var.compartment_ocid
 subnet_id = module.vcn.app_subnet_id
 display_name = "${var.name}-app01"
 shape = var.shape
 ocpus = 2
 memory_in_gbs = 8
 source_image_ocid = var.image_ocid
 ssh_authorized_keys = var.ssh_public_key
 boot_volume_size_in_gbs = 50
}