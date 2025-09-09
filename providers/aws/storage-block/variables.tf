# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-block/variables.tf
# Version: 4.2
# Date: 2025-08-18
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "region" { type = string }
variable "name" { type = string }
variable "az" { type = string }
variable "size_gb" { type = number }
variable "type" { type = string, default = "gp3" }