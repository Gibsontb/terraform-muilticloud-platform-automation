# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-file/variables.tf
# Version: 5.2
# Date: 2025-09-01
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "location" { type = string }
variable "account_name" { type = string }
variable "replication" { type = string, default = "LRS" }
variable "share_name" { type = string }
variable "quota_gb" { type = number, default = 100 }