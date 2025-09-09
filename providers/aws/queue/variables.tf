# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/queue/variables.tf
# Version: 3.0
# Date: 2025-08-24
# ============================================================
variable "region" { type = string }
variable "name" { type = string }
variable "fifo" { type = bool, default = false }