# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/standards/tags/variables.tf
# Version: 4.0
# Date: 2025-08-11
# ============================================================
variable "org"   { type = string }
variable "env"   { type = string }
variable "app"   { type = string }
variable "owner" { type = string, default = "platform" }
variable "extra" { type = map(string), default = {} }