# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-block/main.tf
# Version: 3.8
# Date: 2025-08-17
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "block" {
  source = "../../modules/storage/block/oci-block"
  name = var.name
  availability_domain = var.availability_domain
  compartment_ocid = var.compartment_ocid
  size_gb = var.size_gb
  labels = module.tags.tags
}
output "volume_id" { value = module.block.volume_id }