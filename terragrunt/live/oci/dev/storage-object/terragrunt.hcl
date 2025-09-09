# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/dev/storage-object/terragrunt.hcl
# Version: 7.0
# Date: 2025-09-08
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-object" }
inputs = {
  "name": "oci-dev-object",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE"
}