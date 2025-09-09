# ============================================================
# Author: TGibson
# File: providers/oci/lns-liftshift-instance/variables.tf
# Repo: multicloud-terraform-platform
# Version: 1.6
# Date: 2025-08-28
# ============================================================

variable "name" { type = string }
variable "cidr_block" { type = string }
variable "compartment_ocid" { type = string }
variable "shape" { type = string default = "VM.Standard3.Flex" }
variable "image_ocid" { type = string }
variable "ssh_public_key" { type = string }