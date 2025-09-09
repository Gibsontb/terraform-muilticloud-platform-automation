# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/budget/aws/main.tf
# Version: 6.8
# Date: 2025-08-19
# ============================================================
variable "name" { type=string }
variable "limit_amount" { type=number }
variable "sns_topic_arn" { type=string }
resource "aws_budgets_budget" "b" { name=var.name budget_type="COST" limit_amount=tostring(var.limit_amount) limit_unit="USD" time_unit="MONTHLY" }