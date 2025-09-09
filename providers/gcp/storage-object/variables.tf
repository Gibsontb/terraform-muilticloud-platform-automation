# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-object/variables.tf
# Version: 5.6
# Date: 2025-08-19
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }

variable "name" { type = string }
variable "project" { type = string }
variable "location" { type = string, default = "US" }
variable "versioning" { type = bool, default = true }
variable "lifecycle_newer_versions" { type = number, default = 10 }