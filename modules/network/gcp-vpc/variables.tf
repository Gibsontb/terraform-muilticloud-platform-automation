# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/gcp-vpc/variables.tf
# Version: 7.0
# Date: 2025-09-06
# ============================================================
variable "name"        { type = string }
variable "project"     { type = string }
variable "region"      { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app"  { type = string }
variable "labels"      { type = map(string), default = {} }