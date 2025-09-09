# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/dev/storage-block/terragrunt.hcl
# Version: 6.6
# Date: 2025-08-11
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-block" }
inputs = {
  "name": "oci-dev-block",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "size_gb": 200
}