# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/aws-central-routing/main.tf
# Version: 4.4
# Date: 2025-08-20
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }

variable "central_s3_bucket_arn" { type = string }    # arn:aws:s3:::central-logs-bucket
variable "central_account_id"    { type = string }

# Example bucket policy attachment showing how the central bucket must trust this account
# (Attach on the central account side. Here we output helper JSON.)
output "bucket_policy_snippet" {
  value = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect   = "Allow",
      Principal= { AWS = "*"},
      Action   = ["s3:PutObject"],
      Resource = "${var.central_s3_bucket_arn}/*",
      Condition= { StringEquals = { "s3:x-amz-acl": "bucket-owner-full-control" } }
    }]
  })
}