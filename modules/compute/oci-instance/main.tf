# ============================================================
# Author: TGibson
# File: modules/compute/oci-instance/main.tf
# Repo: multicloud-terraform-platform
# Version: 9.0
# Date: 2025-09-07
# ============================================================

data "oci_identity_availability_domains" "ads" {
 compartment_id = var.tenancy_ocid
}

resource "oci_core_instance" "vm" {
  freeform_tags = var.labels
 compartment_id = var.compartment_ocid
 availability_domain = data.oci_identity_availability_domains.ads.availability_domains[0].name
 shape = var.shape
 display_name = var.display_name
 create_vnic_details {
 subnet_id = var.subnet_id
 assign_public_ip = false
 }
 source_details {
 source_type = "image"
 source_id = var.source_image_ocid
 }
 metadata = {
 ssh_authorized_keys = var.ssh_authorized_keys
 }
}

output "instance_id" { value = oci_core_instance.vm.id }