# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/replication-object/variables.tf
# Version: 3.6
# Date: 2025-08-21
# ============================================================
variable "region" { type = string }
variable "source_bucket" { type = string }
variable "dest_bucket_arn" { type = string }
variable "role_arn" { type = string }
variable "prefix" { type = string, default = "" }