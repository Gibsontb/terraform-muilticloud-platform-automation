# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/gcp-pd/variables.tf
# Version: 6.0
# Date: 2025-08-31
# ============================================================
variable "name"    { type = string }
variable "zone"    { type = string }
variable "type"    { type = string, default = "pd-balanced" }
variable "size_gb" { type = number }
variable "labels"  { type = map(string), default = {} }