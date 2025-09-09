# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-block/variables.tf
# Version: 4.0
# Date: 2025-08-16
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "availability_domain" { type = string }
variable "compartment_ocid" { type = string }
variable "size_gb" { type = number }