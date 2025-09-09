# ============================================================
# Author: TGibson
# File: providers/gcp/lns-liftshift-vm/variables.tf
# Repo: multicloud-terraform-platform
# Version: 2.0
# Date: 2025-09-06
# ============================================================

variable "name" { type = string }
variable "project" { type = string }
variable "region" { type = string }
variable "zone" { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app" { type = string }
variable "machine_type" { type = string default = "e2-standard-4" }