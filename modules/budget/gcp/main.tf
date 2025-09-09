# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/budget/gcp/main.tf
# Version: 7.2
# Date: 2025-08-17
# ============================================================
variable "billing_account" { type=string }
variable "display_name" { type=string }
variable "amount" { type=number }
variable "pubsub_topic" { type=string }
resource "google_billing_budget_budget" "b" { billing_account=var.billing_account display_name=var.display_name }