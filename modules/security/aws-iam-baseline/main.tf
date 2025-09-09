# ============================================================
# Author: TGibson
# File: modules/security/aws-iam-baseline/main.tf
# Repo: multicloud-terraform-platform
# Version: 1.8
# Date: 2025-08-22
# ============================================================

resource "aws_iam_account_alias" "alias" {
 account_alias = var.name
}

resource "aws_iam_group" "readonly" {
 name = "${var.name}-readonly"
}

resource "aws_iam_group_policy_attachment" "readonly" {
 group = aws_iam_group.readonly.name
 policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}