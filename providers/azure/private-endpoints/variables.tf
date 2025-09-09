# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/private-endpoints/variables.tf
# Version: 2.8
# Date: 2025-08-14
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "resource_id" { type = string }
variable "subnet_id" { type = string }
variable "location" { type = string }
variable "group_ids" { type = list(string), default = ["blob"] }