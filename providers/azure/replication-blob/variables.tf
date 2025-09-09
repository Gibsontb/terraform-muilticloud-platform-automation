# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/replication-blob/variables.tf
# Version: 4.0
# Date: 2025-09-07
# ============================================================
variable "name" { type = string }
variable "source_account_id" { type = string }
variable "dest_account_id" { type = string }
variable "rules" {
  type = list(object({
    source_container      = string
    destination_container = string
    min_creation_time     = string
    filter_prefix         = string
  }))
}