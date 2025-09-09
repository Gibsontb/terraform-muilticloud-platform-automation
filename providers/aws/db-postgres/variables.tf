# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/db-postgres/variables.tf
# Version: 6.8
# Date: 2025-08-16
# ============================================================
variable "region" { type = string }
variable "name" { type = string }
variable "engine_version" { type = string, default = "15.3" }
variable "instance_class" { type = string, default = "db.t3.medium" }
variable "username" { type = string, default = "pgadmin" }
variable "password" { type = string }
variable "subnet_ids" { type = list(string) }
variable "vpc_security_group_ids" { type = list(string), default = [] }
variable "allocated_storage" { type = number, default = 50 }