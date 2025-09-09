# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/stage/lns-liftshift-instance/terragrunt.hcl
# Version: 8.8
# Date: 2025-08-30
# ============================================================
# Configure a backend (Terraform Cloud or S3-compatible) for OCI here.
    terraform {
      source = "../../../../../providers/oci/lns-liftshift-instance"
    }
    inputs = {
  "name": "lns-oci",
  "cidr_block": "10.7.0.0/16",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "tenancy_ocid": "ocid1.tenancy.oc1..REPLACE",
  "shape": "VM.Standard3.Flex",
  "image_ocid": "ocid1.image.oc1..REPLACE",
  "ssh_public_key": "ssh-rsa REPLACE_WITH_YOUR_KEY"
}