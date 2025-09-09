# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/k8s-cluster/variables.tf
# Version: 8.2
# Date: 2025-08-28
# ============================================================
variable "name"        { type = string }
variable "location"    { type = string }
variable "k8s_version" { type = string, default = "1.29.0" }
variable "subnet_id"   { type = string }
variable "vm_size"     { type = string, default = "Standard_D4s_v5" }
variable "node_count"  { type = number, default = 2 }
variable "labels"      { type = map(string), default = {} }