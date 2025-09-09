# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/prod/storage-block/terragrunt.hcl
# Version: 7.8
# Date: 2025-09-04
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-block" }
inputs = {
  "name": "oci-prod-block",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "size_gb": 200
}