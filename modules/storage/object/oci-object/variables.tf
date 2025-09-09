# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/oci-object/variables.tf
# Version: 1.8
# Date: 2025-08-11
# ============================================================
variable "name"             { type = string }
variable "compartment_ocid" { type = string }
variable "labels"           { type = map(string), default = {} }