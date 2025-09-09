# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/azure-blob/variables.tf
# Version: 1.0
# Date: 2025-08-15
# ============================================================
variable "name"         { type = string }
variable "location"     { type = string }
variable "account_name" { type = string }
variable "container"    { type = string }
variable "account_tier" { type = string, default = "Standard" }
variable "replication"  { type = string, default = "LRS" } # or GRS/ZRS
variable "versioning"   { type = bool, default = true }
variable "retention_days" { type = number, default = 30 }
variable "labels"       { type = map(string), default = {} }