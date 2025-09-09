# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/dev/k8s-cluster/terragrunt.hcl
# Version: 6.0
# Date: 2025-08-14
# ============================================================
# Configure backend for OCI.
terraform {
  source = "../../../../../providers/oci/k8s-cluster"
}
inputs = {
  "name": "oci-dev-k8s",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "vcn_id": "ocid1.vcn.oc1..REPLACE",
  "lb_subnet_ids": [
    "REPLACE1"
  ],
  "worker_subnet_ids": [
    "REPLACE2"
  ]
}