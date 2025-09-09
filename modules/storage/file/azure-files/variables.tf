# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/azure-files/variables.tf
# Version: 7.2
# Date: 2025-08-25
# ============================================================
variable "name"         { type = string }
variable "location"     { type = string }
variable "account_name" { type = string }
variable "replication"  { type = string, default = "LRS" }
variable "share_name"   { type = string }
variable "quota_gb"     { type = number, default = 100 }
variable "labels"       { type = map(string), default = {} }