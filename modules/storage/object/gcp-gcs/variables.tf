# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/gcp-gcs/variables.tf
# Version: 1.4
# Date: 2025-08-13
# ============================================================
variable "name"        { type = string }
variable "project"     { type = string }
variable "location"    { type = string, default = "US" }
variable "versioning"  { type = bool, default = True }
variable "lifecycle_newer_versions" { type = number, default = 10 }
variable "labels"      { type = map(string), default = {} }