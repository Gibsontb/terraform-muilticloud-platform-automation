# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/k8s-cluster/variables.tf
# Version: 7.6
# Date: 2025-08-12
# ============================================================
variable "name"               { type = string }
variable "region"             { type = string }
variable "k8s_version"        { type = string, default = "1.29" }
variable "vpc_id"             { type = string }
variable "subnet_ids"         { type = list(string) }
variable "node_instance_type" { type = string, default = "t3.large" }
variable "node_min"           { type = number, default = 1 }
variable "node_max"           { type = number, default = 3 }
variable "node_desired"       { type = number, default = 1 }
variable "labels"             { type = map(string), default = {} }