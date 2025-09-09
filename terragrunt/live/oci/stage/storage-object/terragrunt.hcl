# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/stage/storage-object/terragrunt.hcl
# Version: 1.2
# Date: 2025-08-27
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-object" }
inputs = {
  "name": "oci-stage-object",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE"
}