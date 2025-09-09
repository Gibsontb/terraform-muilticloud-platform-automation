# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db/azure-sql/main.tf
# Version: 2.2
# Date: 2025-08-31
# ============================================================
variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "administrator_login" { type = string, default = "sqladmin" }
variable "administrator_password" { type = string }
variable "sku_name" { type = string, default = "GP_Gen5_2" }
variable "labels" { type = map(string), default = {} }

resource "azurerm_mssql_server" "srv" {
  name                         = var.name
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.administrator_login
  administrator_login_password = var.administrator_password
  minimum_tls_version          = "1.2"
  tags = var.labels
}

resource "azurerm_mssql_database" "db" {
  name           = "${var.name}-db"
  server_id      = azurerm_mssql_server.srv.id
  sku_name       = var.sku_name
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  zone_redundant = false
}

output "server_fqdn" { value = azurerm_mssql_server.srv.fully_qualified_domain_name }