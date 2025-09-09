# ============================================================
# Author: TGibson
# File: terragrunt/live/oci/dev/lns-liftshift-instance/terragrunt.hcl
# Repo: multicloud-terraform-platform
# Version: 6.4
# Date: 2025-08-12
# ============================================================

# Configure a backend in this file if desired (e.g., Terraform Cloud) using a remote_state block.

terraform {
  source = "../../../../../providers/oci/lns-liftshift-instance"
}

inputs =   {"name": "tg-oci-lns", "cidr_block": "10.7.0.0/16", "compartment_ocid": "ocid1.compartment.oc1..aaaa...", "shape": "VM.Standard3.Flex", "image_ocid": "ocid1.image.oc1..aaaa...", "ssh_public_key": "ssh-rsa AAAA..."}