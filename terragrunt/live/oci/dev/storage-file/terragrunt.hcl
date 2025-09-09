# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/oci/dev/storage-file/terragrunt.hcl
# Version: 6.8
# Date: 2025-09-09
# ============================================================
# Configure OCI backend
terraform { source = "../../../../../providers/oci/storage-file" }
inputs = {
  "name": "oci-dev-file",
  "compartment_ocid": "ocid1.compartment.oc1..REPLACE",
  "availability_domain": "AD-1",
  "subnet_ocid": "ocid1.subnet.oc1..REPLACE"
}