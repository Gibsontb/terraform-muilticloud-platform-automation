# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/private-psc/variables.tf
# Version: 2.6
# Date: 2025-09-03
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "name" { type = string }
variable "project" { type = string }
variable "region"  { type = string }
variable "network" { type = string }
variable "subnetwork" { type = string }
variable "target_service" { type = string }