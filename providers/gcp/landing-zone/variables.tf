# ============================================================
# Author: TGibson
# File: providers/gcp/landing-zone/variables.tf
# Repo: multicloud-terraform-platform
# Version: 9.0
# Date: 2025-08-13
# ============================================================

variable "name" { type = string }
variable "project" { type = string }
variable "region" { type = string }
variable "subnet_edge" { type = string }
variable "subnet_app" { type = string }