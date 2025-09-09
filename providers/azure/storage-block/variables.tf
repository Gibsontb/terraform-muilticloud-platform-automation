# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/storage-block/variables.tf
# Version: 4.6
# Date: 2025-09-04
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "sku" { type = string, default = "Premium_LRS" }
variable "size_gb" { type = number }