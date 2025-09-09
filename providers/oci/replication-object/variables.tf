# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/replication-object/variables.tf
# Version: 3.4
# Date: 2025-08-19
# ============================================================
variable "bucket" { type = string }
variable "compartment_ocid" { type = string }
variable "namespace" { type = string }
variable "destination_region" { type = string }
variable "destination_bucket" { type = string }