# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-file/variables.tf
# Version: 5.0
# Date: 2025-08-22
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "project" { type = string }
variable "zone" { type = string }
variable "network" { type = string }
variable "reserved_ip_range" { type = string }
variable "capacity_gb" { type = number, default = 1024 }
variable "tier" { type = string, default = "STANDARD" }