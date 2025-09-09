# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/replication-transfer/variables.tf
# Version: 3.8
# Date: 2025-08-28
# ============================================================
variable "name" { type = string }
variable "project" { type = string }
variable "schedule_start_date" { type = string }
variable "source_bucket" { type = string }
variable "dest_bucket" { type = string }