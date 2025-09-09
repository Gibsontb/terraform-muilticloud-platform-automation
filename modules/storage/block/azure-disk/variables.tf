# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/azure-disk/variables.tf
# Version: 5.6
# Date: 2025-09-02
# ============================================================
variable "name"                { type = string }
variable "location"            { type = string }
variable "resource_group_name" { type = string }
variable "sku"                 { type = string, default = "Premium_LRS" }
variable "size_gb"             { type = number }
variable "labels"              { type = map(string), default = {} }