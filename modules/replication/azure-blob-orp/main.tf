# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/replication/azure-blob-orp/main.tf
# Version: 1.2
# Date: 2025-08-25
# ============================================================
variable "source_account_id" { type = string }
variable "dest_account_id"   { type = string }
variable "name"              { type = string }
variable "rules" { 
  type = list(object({
    source_container      = string
    destination_container = string
    min_creation_time     = string
    filter_prefix         = string
  }))
}

resource "azurerm_storage_object_replication" "orp" {
  name                 = var.name
  source_storage_account_id      = var.source_account_id
  destination_storage_account_id = var.dest_account_id
  dynamic "rules" {
    for_each = var.rules
    content {
      source_container_name      = rules.value.source_container
      destination_container_name = rules.value.destination_container
      filter {
        min_creation_time = rules.value.min_creation_time
        prefix_match      = [rules.value.filter_prefix]
      }
    }
  }
}