# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/azure-vnet/main.tf
# Version: 6.2
# Date: 2025-08-11
# ============================================================
locals { name = var.name }

resource "azurerm_resource_group" "rg" {
  name     = "${var.name}-rg"
  location = var.location
  tags     = var.labels
}

resource "azurerm_virtual_network" "vnet" {
  name                = "${var.name}-vnet"
  address_space       = [var.address_space]
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.labels
}

resource "azurerm_subnet" "edge" {
  name                 = "edge"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_edge]
}

resource "azurerm_subnet" "app" {
  name                 = "app"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_app]
  private_endpoint_network_policies_enabled = true
}

# NAT Gateway (optional, for egress)
resource "azurerm_public_ip" "nat" {
  count               = var.enable_nat_gateway ? 1 : 0
  name                = "${var.name}-nat-pip"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.labels
}

resource "azurerm_nat_gateway" "ngw" {
  count               = var.enable_nat_gateway ? 1 : 0
  name                = "${var.name}-ngw"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku_name            = "Standard"
  tags                = var.labels
}

resource "azurerm_nat_gateway_public_ip_association" "nat" {
  count                = var.enable_nat_gateway ? 1 : 0
  nat_gateway_id       = azurerm_nat_gateway.ngw[0].id
  public_ip_address_id = azurerm_public_ip.nat[0].id
}

resource "azurerm_subnet_nat_gateway_association" "app" {
  count      = var.enable_nat_gateway ? 1 : 0
  subnet_id  = azurerm_subnet.app.id
  nat_gateway_id = azurerm_nat_gateway.ngw[0].id
}

# NSGs baseline
resource "azurerm_network_security_group" "edge" {
  name                = "${var.name}-edge-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.labels
}

resource "azurerm_network_security_group" "app" {
  name                = "${var.name}-app-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  tags                = var.labels
}

resource "azurerm_subnet_network_security_group_association" "edge" {
  subnet_id                 = azurerm_subnet.edge.id
  network_security_group_id = azurerm_network_security_group.edge.id
}
resource "azurerm_subnet_network_security_group_association" "app" {
  subnet_id                 = azurerm_subnet.app.id
  network_security_group_id = azurerm_network_security_group.app.id
}

output "resource_group_name" { value = azurerm_resource_group.rg.name }
output "vnet_id"             { value = azurerm_virtual_network.vnet.id }
output "subnet_edge_id"      { value = azurerm_subnet.edge.id }
output "subnet_app_id"       { value = azurerm_subnet.app.id }