# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/oci-vcn/variables.tf
# Version: 7.4
# Date: 2025-09-04
# ============================================================
variable "name"             { type = string }
variable "cidr_block"       { type = string }
variable "subnet_edge"      { type = string }
variable "subnet_app"       { type = string }
variable "compartment_ocid" { type = string }
variable "labels"           { type = map(string), default = {} }