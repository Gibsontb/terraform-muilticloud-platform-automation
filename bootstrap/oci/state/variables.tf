
# ============================================================
# Author: TGibson
# File: bootstrap/oci/state/variables.tf
# Repo: multicloud-terraform-platform
# Version: 7.4
# Date: 2025-08-27
# ============================================================

variable "region"           { type = string }
variable "tenancy_ocid"     { type = string }
variable "user_ocid"        { type = string }
variable "fingerprint"      { type = string }
variable "private_key_path" { type = string }
variable "compartment_ocid" { type = string }
variable "bucket_name"      { type = string }