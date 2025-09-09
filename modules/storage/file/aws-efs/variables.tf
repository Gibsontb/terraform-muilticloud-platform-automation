# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/aws-efs/variables.tf
# Version: 6.8
# Date: 2025-08-27
# ============================================================
variable "name"         { type = string }
variable "vpc_id"       { type = string }
variable "subnet_ids"   { type = list(string) }
variable "allowed_cidrs"{ type = list(string), default = ["10.0.0.0/8"] }
variable "labels"       { type = map(string), default = {} }