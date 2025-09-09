# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/aws-vpc/variables.tf
# Version: 6.0
# Date: 2025-08-12
# ============================================================
variable "name"        { type = string }
variable "cidr_block"  { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app"  { type = string }
variable "labels"      { type = map(string), default = {} }

variable "enable_flow_logs"         { type = bool, default = false }
variable "flow_logs_destination_arn"{ type = string, default = null }