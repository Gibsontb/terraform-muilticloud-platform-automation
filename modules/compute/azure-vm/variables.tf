# ============================================================
# Author: TGibson
# File: modules/compute/azure-vm/variables.tf
# Repo: multicloud-terraform-platform
# Version: 8.4
# Date: 2025-08-11
# ============================================================

variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name"{ type = string, default = null }
variable "subnet_id" { type = string }
variable "vm_size" { type = string }
variable "admin_username" { type = string }
variable "ssh_public_key" { type = string }
variable "os_publisher" { type = string }
variable "os_offer" { type = string }
variable "os_sku" { type = string }
variable "os_version" { type = string }

variable "labels" { type = map(string) default = {} }