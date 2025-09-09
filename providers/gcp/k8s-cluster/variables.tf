# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/k8s-cluster/variables.tf
# Version: 8.0
# Date: 2025-08-18
# ============================================================
variable "name"         { type = string }
variable "project"      { type = string }
variable "region"       { type = string }
variable "network"      { type = string }
variable "subnetwork"   { type = string }
variable "node_count"   { type = number, default = 2 }
variable "machine_type" { type = string, default = "e2-standard-4" }
variable "labels"       { type = map(string), default = {} }