# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/oci-fss/variables.tf
# Version: 8.0
# Date: 2025-08-21
# ============================================================
variable "name"               { type = string }
variable "compartment_ocid"   { type = string }
variable "availability_domain"{ type = string }
variable "subnet_ocid"        { type = string }
variable "labels"             { type = map(string), default = {} }