# ============================================================
# Author: TGibson
# File: modules/compute/gcp-vm/variables.tf
# Repo: multicloud-terraform-platform
# Version: 8.8
# Date: 2025-09-08
# ============================================================

variable "name" { type = string }
variable "zone" { type = string }
variable "subnet" { type = string }
variable "machine_type" { type = string }
variable "image_self_link" { type = string }
variable "disk_size_gb" { type = number default = 50 }

variable "labels" { type = map(string) default = {} }