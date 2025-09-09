# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/azure/k8s-cluster/main.tf
# Version: 8.0
# Date: 2025-08-29
# ============================================================
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = ">= 3.0" }
  }
}
provider "azurerm" { features {} }

resource "azurerm_resource_group" "rg" {
  name     = "${var.name}-rg"
  location = var.location
  tags     = var.labels
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "${var.name}-dns"

  default_node_pool {
    name       = "system"
    vm_size    = var.vm_size
    node_count = var.node_count
    vnet_subnet_id = var.subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

  kubernetes_version = var.k8s_version
  tags = var.labels
}

output "cluster_name" { value = azurerm_kubernetes_cluster.aks.name }
output "resource_group" { value = azurerm_resource_group.rg.name }