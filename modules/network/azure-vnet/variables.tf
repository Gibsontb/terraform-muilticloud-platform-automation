# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/azure-vnet/variables.tf
# Version: 6.6
# Date: 2025-09-08
# ============================================================
variable "name"          { type = string }
variable "location"      { type = string }
variable "address_space" { type = string }
variable "subnet_edge"   { type = string }
variable "subnet_app"    { type = string }
variable "enable_nat_gateway" { type = bool, default = true }
variable "labels"        { type = map(string), default = {} }