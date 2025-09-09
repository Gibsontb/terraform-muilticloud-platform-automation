# ============================================================
# Author: TGibson
# File: terragrunt/live/oci/dev/landing-zone/terragrunt.hcl
# Repo: multicloud-terraform-platform
# Version: 6.2
# Date: 2025-08-13
# ============================================================

# Configure a backend in this file if desired (e.g., Terraform Cloud) using a remote_state block.

terraform {
  source = "../../../../../providers/oci/landing-zone"
}

inputs =   {"name": "tg-oci-lz", "region": "us-ashburn-1", "cidr_block": "10.6.0.0/16", "compartment_ocid": "ocid1.compartment.oc1..aaaa...", "tenancy_ocid": "ocid1.tenancy.oc1..aaaa...", "user_ocid": "ocid1.user.oc1..aaaa...", "fingerprint": "aa:bb:...", "private_key_path": "~/.oci/oci_api_key.pem"}