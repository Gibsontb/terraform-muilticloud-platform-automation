# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/stage/storage-file/terragrunt.hcl
# Version: 1.0
# Date: 2025-08-28
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-file" }
inputs = {
  "name": "oci-stage-file",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "subnet_ocid": "ocid1.subnet.oc1..REPLACE"
}