# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/aws-ebs/variables.tf
# Version: 5.2
# Date: 2025-09-04
# ============================================================
variable "name"    { type = string }
variable "az"      { type = string }
variable "size_gb" { type = number }
variable "type"    { type = string, default = "gp3" }
variable "labels"  { type = map(string), default = {} }