# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/private/oci-service-gateway/main.tf
# Version: 8.2
# Date: 2025-08-31
# ============================================================
variable "compartment_ocid" { type = string }
variable "vcn_id"           { type = string }
variable "services"         { type = list(string), default = ["all-services-in-oracle-services-network"] }
variable "name"             { type = string, default = "svc-gw" }
variable "labels"           { type = map(string), default = {} }

data "oci_core_services" "all" {}

resource "oci_core_service_gateway" "sgw" {
  compartment_id = var.compartment_ocid
  vcn_id         = var.vcn_id
  display_name   = var.name
  services = [
    for s in data.oci_core_services.all.services :
    s.id if contains(var.services, s.name) || contains(var.services, "all-services-in-oracle-services-network")
  ]
  freeform_tags = var.labels
}

output "service_gateway_id" { value = oci_core_service_gateway.sgw.id }