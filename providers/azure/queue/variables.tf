# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/queue/variables.tf
# Version: 3.4
# Date: 2025-08-11
# ============================================================
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "sku" { type = string, default = "Standard" }
variable "queue_name" { type = string, default = "q1" }