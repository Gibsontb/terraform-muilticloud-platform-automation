# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/budget/oci/main.tf
# Version: 7.4
# Date: 2025-08-16
# ============================================================
variable "compartment_ocid" { type=string }
variable "amount" { type=number }
variable "display_name" { type=string }
resource "oci_budget_budget" "b" { compartment_id=var.compartment_ocid amount=var.amount reset_period="MONTHLY" display_name=var.display_name }