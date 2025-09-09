# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ci/azure-oidc/main.tf
# Version: 4.2
# Date: 2025-09-01
# ============================================================
terraform {
  required_providers {
    azuread = { source = "hashicorp/azuread" }
    azurerm = { source = "hashicorp/azurerm" }
  }
}
provider "azuread" {}
provider "azurerm" { features {} }
variable "app_display_name" { type = string }
variable "repo" { type = string }
variable "subscription_id" { type = string }
resource "azuread_application" "app" { display_name = var.app_display_name }
resource "azuread_service_principal" "sp" { client_id = azuread_application.app.client_id }
resource "azuread_application_federated_identity_credential" "fic" {
  application_object_id = azuread_application.app.object_id
  display_name          = "github-actions"
  audiences             = ["api://AzureADTokenExchange"]
  issuer                = "https://token.actions.githubusercontent.com"
  subject               = "repo:${var.repo}:ref:refs/heads/main"
}
resource "azurerm_role_assignment" "ra" {
  scope                = "/subscriptions/${var.subscription_id}"
  role_definition_name = "Contributor"
  principal_id         = azuread_service_principal.sp.object_id
}
output "client_id" { value = azuread_application.app.client_id }