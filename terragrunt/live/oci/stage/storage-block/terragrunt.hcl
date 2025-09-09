# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/stage/storage-block/terragrunt.hcl
# Version: 9.0
# Date: 2025-08-29
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-block" }
inputs = {
  "name": "oci-stage-block",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "size_gb": 200
}