# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/db-sql/variables.tf
# Version: 7.4
# Date: 2025-09-01
# ============================================================
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "administrator_login" { type = string, default = "sqladmin" }
variable "administrator_password" { type = string }
variable "sku_name" { type = string, default = "GP_Gen5_2" }