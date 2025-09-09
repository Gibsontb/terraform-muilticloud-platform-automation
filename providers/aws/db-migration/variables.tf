# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/db-migration/variables.tf
# Version: 6.2
# Date: 2025-08-19
# ============================================================
variable "region" { type = string }
variable "replication_instance_class" { type = string, default = "dms.t3.medium" }
variable "replication_instance_allocated_storage" { type = number, default = 50 }
variable "replication_subnet_group_id" { type = string }
variable "vpc_security_group_ids" { type = list(string), default = [] }
variable "source_engine" { type = string }
variable "target_engine" { type = string }
variable "source_endpoint" { type = map(string) }
variable "target_endpoint" { type = map(string) }