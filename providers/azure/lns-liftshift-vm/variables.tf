# ============================================================
# Author: TGibson
# File: providers/azure/lns-liftshift-vm/variables.tf
# Repo: multicloud-terraform-platform
# Version: 2.2
# Date: 2025-08-17
# ============================================================

variable "name" { type = string }
variable "location" { type = string }
variable "address_space" { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app" { type = string }
variable "vm_size" { type = string default = "Standard_D4s_v5" }
variable "admin_username" { type = string default = "ubuntu" }
variable "ssh_public_key" { type = string }