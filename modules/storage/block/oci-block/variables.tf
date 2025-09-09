# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/oci-block/variables.tf
# Version: 6.4
# Date: 2025-08-29
# ============================================================
variable "name"               { type = string }
variable "availability_domain"{ type = string }
variable "compartment_ocid"   { type = string }
variable "size_gb"            { type = number }
variable "labels"             { type = map(string), default = {} }