# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-object/variables.tf
# Version: 5.8
# Date: 2025-08-29
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }

variable "name" { type = string }
variable "location" { type = string }
variable "account_name" { type = string }
variable "container" { type = string }
variable "account_tier" { type = string, default = "Standard" }
variable "replication" { type = string, default = "LRS" }
variable "versioning" { type = bool, default = true }
variable "retention_days" { type = number, default = 30 }