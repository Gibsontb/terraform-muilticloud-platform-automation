# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/queue/azure-servicebus/main.tf
# Version: 8.6
# Date: 2025-08-29
# ============================================================
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "sku" { type = string, default = "Standard" }
variable "queue_name" { type = string, default = "q1" }

resource "azurerm_servicebus_namespace" "ns" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = var.sku
}

resource "azurerm_servicebus_queue" "q" {
  name         = var.queue_name
  namespace_id = azurerm_servicebus_namespace.ns.id
}

output "namespace_name" { value = azurerm_servicebus_namespace.ns.name }
output "queue_name"     { value = azurerm_servicebus_queue.q.name }