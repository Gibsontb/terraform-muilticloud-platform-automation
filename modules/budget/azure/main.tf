# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/budget/azure/main.tf
# Version: 7.0
# Date: 2025-08-18
# ============================================================
provider "azurerm" { features {} }
variable "name" { type=string }
variable "subscription_id" { type=string }
variable "amount" { type=number }
variable "contact_emails" { type=list(string) }
resource "azurerm_consumption_budget_subscription" "b" { name=var.name subscription_id=var.subscription_id amount=var.amount time_grain="Monthly" }