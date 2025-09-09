# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-object/variables.tf
# Version: 5.4
# Date: 2025-08-12
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "region" { type = string }
variable "name" { type = string }
variable "versioning" { type = bool, default = true }
variable "force_destroy" { type = bool, default = false }
variable "lifecycle_days" { type = number, default = 30 }
variable "kms_key_id" { type = string, default = null }