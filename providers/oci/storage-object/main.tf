# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-object/main.tf
# Version: 5.0
# Date: 2025-08-11
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "bucket" {
  source = "../../modules/storage/object/oci-object"
  name   = var.name
  compartment_ocid = var.compartment_ocid
  labels = module.tags.tags
}
output "bucket" { value = module.bucket.bucket }