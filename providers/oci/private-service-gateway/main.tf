# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/private-service-gateway/main.tf
# Version: 2.0
# Date: 2025-08-26
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }
module "sgw" {
  source = "../../modules/private/oci-service-gateway"
  compartment_ocid = var.compartment_ocid
  vcn_id = var.vcn_id
  services = var.services
  name = var.name
  labels = module.tags.tags
}
output "service_gateway_id" { value = module.sgw.service_gateway_id }