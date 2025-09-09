# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/replication-object/main.tf
# Version: 3.2
# Date: 2025-08-20
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
module "replication" {
  source = "../../modules/replication/oci-object-replication"
  bucket = var.bucket
  compartment_ocid = var.compartment_ocid
  namespace = var.namespace
  destination_region = var.destination_region
  destination_bucket = var.destination_bucket
}