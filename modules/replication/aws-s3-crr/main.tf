# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/replication/aws-s3-crr/main.tf
# Version: 1.0
# Date: 2025-08-26
# ============================================================
variable "source_bucket" { type = string }
variable "dest_bucket_arn" { type = string }
variable "role_arn" { type = string } # IAM role permitting CRR
variable "prefix"   { type = string, default = "" }

resource "aws_s3_bucket_replication_configuration" "crr" {
  bucket = var.source_bucket
  role   = var.role_arn
  rule {
    id     = "crr"
    status = "Enabled"
    filter { prefix = var.prefix }
    destination {
      bucket        = var.dest_bucket_arn
      metrics { status = "Enabled" }
      replication_time { status = "Disabled" }
    }
  }
}