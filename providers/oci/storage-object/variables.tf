# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-object/variables.tf
# Version: 5.2
# Date: 2025-09-09
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "compartment_ocid" { type = string }