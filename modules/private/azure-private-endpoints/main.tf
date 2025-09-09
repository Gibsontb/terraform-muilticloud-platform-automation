# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/private/azure-private-endpoints/main.tf
# Version: 7.8
# Date: 2025-09-02
# ============================================================
variable "resource_id"  { type = string } # target resource id (e.g. storage account, key vault, acr)
variable "subnet_id"    { type = string }
variable "location"     { type = string }
variable "name"         { type = string }
variable "group_ids"    { type = list(string), default = ["blob"] } # blob|file|vault|registry etc.
variable "labels"       { type = map(string), default = {} }

resource "azurerm_private_endpoint" "pe" {
  name                = var.name
  location            = var.location
  subnet_id           = var.subnet_id
  private_service_connection {
    name                           = "${var.name}-psc"
    is_manual_connection           = false
    private_connection_resource_id = var.resource_id
    subresource_names              = var.group_ids
  }
  tags = var.labels
}

output "private_endpoint_id" { value = azurerm_private_endpoint.pe.id }