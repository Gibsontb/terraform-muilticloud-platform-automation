# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/oci-vcn/main.tf
# Version: 7.2
# Date: 2025-09-05
# ============================================================
locals { name = var.name }

resource "oci_core_vcn" "vcn" {
  cidr_block     = var.cidr_block
  compartment_id = var.compartment_ocid
  display_name   = "${var.name}-vcn"
  freeform_tags  = var.labels
}

resource "oci_core_internet_gateway" "igw" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id
  display_name   = "${var.name}-igw"
  is_enabled     = true
  freeform_tags  = var.labels
}

resource "oci_core_nat_gateway" "nat" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id
  display_name   = "${var.name}-nat"
  freeform_tags  = var.labels
}

resource "oci_core_route_table" "public" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id
  display_name   = "${var.name}-public-rt"
  route_rules = [{
    cidr_block        = "0.0.0.0/0"
    network_entity_id = oci_core_internet_gateway.igw.id
    description       = "Internet egress"
  }]
  freeform_tags  = var.labels
}

resource "oci_core_route_table" "private" {
  compartment_id = var.compartment_ocid
  vcn_id         = oci_core_vcn.vcn.id
  display_name   = "${var.name}-private-rt"
  route_rules = [{
    cidr_block        = "0.0.0.0/0"
    network_entity_id = oci_core_nat_gateway.nat.id
    description       = "NAT egress"
  }]
  freeform_tags  = var.labels
}

resource "oci_core_subnet" "edge" {
  cidr_block                 = var.subnet_edge
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.vcn.id
  display_name               = "${var.name}-edge"
  prohibit_public_ip_on_vnic = false
  route_table_id             = oci_core_route_table.public.id
  security_list_ids          = [oci_core_default_security_list.default.id]
  freeform_tags              = var.labels
}

resource "oci_core_subnet" "app" {
  cidr_block                 = var.subnet_app
  compartment_id             = var.compartment_ocid
  vcn_id                     = oci_core_vcn.vcn.id
  display_name               = "${var.name}-app"
  prohibit_public_ip_on_vnic = true
  route_table_id             = oci_core_route_table.private.id
  security_list_ids          = [oci_core_default_security_list.default.id]
  freeform_tags              = var.labels
}

data "oci_core_vcn" "current" {
  vcn_id = oci_core_vcn.vcn.id
}

resource "oci_core_default_security_list" "default" {
  manage_default_resource_id = data.oci_core_vcn.current.default_security_list_id
  egress_security_rules = [{
    protocol    = "all"
    destination = "0.0.0.0/0"
  }]
  ingress_security_rules = [{
    protocol = "6"
    source   = "0.0.0.0/0"
    tcp_options = { min = 22, max = 22 }
  }]
  freeform_tags = var.labels
}

output "vcn_id"         { value = oci_core_vcn.vcn.id }
output "subnet_edge_id" { value = oci_core_subnet.edge.id }
output "subnet_app_id"  { value = oci_core_subnet.app.id }