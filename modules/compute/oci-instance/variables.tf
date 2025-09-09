# ============================================================
# Author: TGibson
# File: modules/compute/oci-instance/variables.tf
# Repo: multicloud-terraform-platform
# Version: 1.0
# Date: 2025-09-06
# ============================================================

variable "tenancy_ocid" { type = string }
variable "compartment_ocid" { type = string }
variable "subnet_id" { type = string }
variable "display_name" { type = string, default = "app01" }
variable "shape" { type = string }
variable "source_image_ocid" { type = string }
variable "ssh_authorized_keys"{ type = string }

variable "labels" { type = map(string) default = {} }