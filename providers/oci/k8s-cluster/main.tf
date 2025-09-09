# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/k8s-cluster/main.tf
# Version: 7.6
# Date: 2025-09-08
# ============================================================
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    oci = { source = "oracle/oci", version = ">= 5.0" }
  }
}
provider "oci" {}

resource "oci_containerengine_cluster" "oke" {
  name          = var.name
  compartment_id = var.compartment_ocid
  vcn_id         = var.vcn_id
  kubernetes_version = var.k8s_version
  options {
    service_lb_subnet_ids = var.lb_subnet_ids
  }
  freeform_tags = var.labels
}

resource "oci_containerengine_node_pool" "pool" {
  name            = "${var.name}-pool"
  compartment_id  = var.compartment_ocid
  cluster_id      = oci_containerengine_cluster.oke.id
  kubernetes_version = var.k8s_version
  node_shape      = var.shape
  node_config_details {
    size = var.node_count
    placement_configs = [for s in var.worker_subnet_ids : { subnet_id = s }]
    is_pv_encryption_in_transit_enabled = true
  }
  freeform_tags = var.labels
}

output "cluster_name" { value = oci_containerengine_cluster.oke.name }