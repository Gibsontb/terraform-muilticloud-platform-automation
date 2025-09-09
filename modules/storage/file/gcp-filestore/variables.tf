# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/gcp-filestore/variables.tf
# Version: 7.6
# Date: 2025-08-23
# ============================================================
variable "name"              { type = string }
variable "zone"              { type = string }
variable "network"           { type = string }
variable "reserved_ip_range" { type = string }
variable "capacity_gb"       { type = number, default = 1024 }
variable "tier"              { type = string, default = "STANDARD" }
variable "labels"            { type = map(string), default = {} }