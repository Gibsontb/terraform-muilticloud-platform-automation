# ============================================================
# Author: TGibson
# File: providers/oci/landing-zone/variables.tf
# Repo: multicloud-terraform-platform
# Version: 8.8
# Date: 2025-09-02
# ============================================================

variable "name" { type = string }
variable "region" { type = string }
variable "cidr_block" { type = string }
variable "compartment_ocid" { type = string }
variable "tenancy_ocid" { type = string }
variable "user_ocid" { type = string }
variable "fingerprint" { type = string }
variable "private_key_path" { type = string }