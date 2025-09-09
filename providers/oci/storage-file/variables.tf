# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/storage-file/variables.tf
# Version: 4.6
# Date: 2025-08-13
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "compartment_ocid" { type = string }
variable "availability_domain" { type = string }
variable "subnet_ocid" { type = string }