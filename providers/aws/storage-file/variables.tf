# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/storage-file/variables.tf
# Version: 4.8
# Date: 2025-08-15
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "region" { type = string }
variable "name" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "allowed_cidrs" { type = list(string), default = ["10.0.0.0/8"] }