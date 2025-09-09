# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/prod/landing-zone/terragrunt.hcl
# Version: 7.4
# Date: 2025-09-06
# ============================================================
# Configure a backend (Terraform Cloud or S3-compatible) for OCI here.
    terraform {
      source = "../../../../../providers/oci/landing-zone"
    }
    inputs = {
  "name": "lz-oci",
  "region": "us-ashburn-1",
  "cidr_block": "10.6.0.0/16",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "tenancy_ocid": "ocid1.tenancy.oc1..REPLACE",
  "user_ocid": "ocid1.user.oc1..REPLACE",
  "fingerprint": "RE:PL:AC:E",
  "private_key_path": "~/.oci/oci_api_key.pem"
}