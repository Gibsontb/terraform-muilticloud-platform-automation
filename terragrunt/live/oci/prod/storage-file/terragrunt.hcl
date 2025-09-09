# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/prod/storage-file/terragrunt.hcl
# Version: 8.0
# Date: 2025-09-03
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-file" }
inputs = {
  "name": "oci-prod-file",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "subnet_ocid": "ocid1.subnet.oc1..REPLACE"
}