# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/aws-central-logs/main.tf
# Version: 4.2
# Date: 2025-08-21
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
variable "bucket_name" { type = string }
resource "aws_s3_bucket" "logs" { bucket = var.bucket_name }
resource "aws_cloudtrail" "org" {
  name           = "org-trail"
  s3_bucket_name = aws_s3_bucket.logs.id
  is_multi_region_trail = true
  include_global_service_events = true
}
output "bucket" { value = aws_s3_bucket.logs.bucket }