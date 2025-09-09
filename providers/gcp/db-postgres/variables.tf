# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/db-postgres/variables.tf
# Version: 7.2
# Date: 2025-08-22
# ============================================================
variable "name" { type = string }
variable "project" { type = string }
variable "region" { type = string }
variable "tier" { type = string, default = "db-custom-2-7680" }