# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/prod/storage-object/terragrunt.hcl
# Version: 8.2
# Date: 2025-09-02
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-object" }
inputs = {
  "name": "oci-prod-object",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE"
}