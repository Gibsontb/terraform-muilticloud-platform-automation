# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-file/main.tf
# Version: 4.4
# Date: 2025-08-14
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}

module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }

module "fss" {
  source = "../../modules/storage/file/oci-fss"
  name = var.name
  compartment_ocid = var.compartment_ocid
  availability_domain = var.availability_domain
  subnet_ocid = var.subnet_ocid
  labels = module.tags.tags
}
output "file_system_id" { value = module.fss.file_system_id }
output "mount_target_id" { value = module.fss.mount_target_id }