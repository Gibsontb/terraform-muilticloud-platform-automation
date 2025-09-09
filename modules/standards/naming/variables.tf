# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/standards/naming/variables.tf
# Version: 3.6
# Date: 2025-08-13
# ============================================================
variable "org"         { type = string }
variable "env"         { type = string }
variable "app"         { type = string }
variable "component"   { type = string }
variable "region_suffix" { type = string, default = null }