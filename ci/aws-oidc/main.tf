# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ci/aws-oidc/main.tf
# Version: 4.0
# Date: 2025-09-02
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
variable "role_name" { type = string }
variable "repo" { type = string } # org/name
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = ["6938fd4d98bab03faadb97b34396831e3780aea1"]
}
data "aws_iam_policy_document" "assume" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals { type = "Federated"; identifiers = [aws_iam_openid_connect_provider.github.arn] }
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:${var.repo}:*"]
    }
  }
}
resource "aws_iam_role" "ci" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.assume.json
}
resource "aws_iam_role_policy" "terraform" {
  name = "${var.role_name}-terraform"
  role = aws_iam_role.ci.id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = ["sts:GetCallerIdentity","ec2:Describe*","s3:*","iam:PassRole"],
      Resource = "*"
    }]
  })
}
output "role_arn" { value = aws_iam_role.ci.arn }