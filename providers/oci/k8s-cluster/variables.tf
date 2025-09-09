# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/k8s-cluster/variables.tf
# Version: 7.8
# Date: 2025-09-07
# ============================================================
variable "name"             { type = string }
variable "compartment_ocid" { type = string }
variable "vcn_id"           { type = string }
variable "lb_subnet_ids"    { type = list(string) }
variable "worker_subnet_ids"{ type = list(string) }
variable "k8s_version"      { type = string, default = "v1.29.1" }
variable "shape"            { type = string, default = "VM.Standard3.Flex" }
variable "node_count"       { type = number, default = 2 }
variable "labels"           { type = map(string), default = {} }