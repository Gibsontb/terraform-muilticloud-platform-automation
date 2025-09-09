# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/aws-s3/variables.tf
# Version: 8.8
# Date: 2025-08-17
# ============================================================
variable "name"           { type = string }
variable "versioning"     { type = bool, default = true }
variable "force_destroy"  { type = bool, default = false }
variable "lifecycle_days" { type = number, default = 30 }
variable "kms_key_id"     { type = string, default = null }
variable "labels"         { type = map(string), default = {} }