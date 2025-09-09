# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/container-registry/variables.tf
# Version: 6.4
# Date: 2025-08-15
# ============================================================
variable "compartment_ocid" { type = string }
variable "name" { type = string }
variable "is_public" { type = bool, default = false }