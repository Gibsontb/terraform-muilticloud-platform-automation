# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/private-service-gateway/variables.tf
# Version: 2.2
# Date: 2025-08-25
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string, default = "svc-gw" }
variable "compartment_ocid" { type = string }
variable "vcn_id" { type = string }
variable "services" { type = list(string), default = ["all-services-in-oracle-services-network"] }