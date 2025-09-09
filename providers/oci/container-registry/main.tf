# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/container-registry/main.tf
# Version: 6.2
# Date: 2025-08-16
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
module "ocir" { source = "../../modules/container/oci-ocir" compartment_ocid = var.compartment_ocid name = var.name is_public = var.is_public }
output "id" { value = module.ocir.id }