# ============================================================
# Author: TGibson
# File: providers/azure/landing-zone/variables.tf
# Repo: multicloud-terraform-platform
# Version: 1.0
# Date: 2025-08-23
# ============================================================

variable "name" { type = string }
variable "location" { type = string }
variable "address_space" { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app" { type = string }