# ============================================================
# Author: TGibson
# File: providers/aws/landing-zone/variables.tf
# Repo: multicloud-terraform-platform
# Version: 8.8
# Date: 2025-09-05
# ============================================================

variable "name" { type = string }
variable "region" { type = string }
variable "cidr_block" { type = string }
variable "az_count" { type = number default = 2 }