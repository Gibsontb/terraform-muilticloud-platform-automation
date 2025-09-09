# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/storage-block/variables.tf
# Version: 4.4
# Date: 2025-08-25
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "project" { type = string }
variable "name" { type = string }
variable "zone" { type = string }
variable "type" { type = string, default = "pd-balanced" }
variable "size_gb" { type = number }