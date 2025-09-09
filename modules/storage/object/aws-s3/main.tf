# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/object/aws-s3/main.tf
# Version: 8.6
# Date: 2025-08-18
# ============================================================
resource "aws_s3_bucket" "b" {
  bucket = var.name
  force_destroy = var.force_destroy
  tags = merge({ Name = var.name }, var.labels)
}

resource "aws_s3_bucket_versioning" "v" {
  bucket = aws_s3_bucket.b.id
  versioning_configuration { status = var.versioning ? "Enabled" : "Suspended" }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
  bucket = aws_s3_bucket.b.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_key_id == null ? "AES256" : "aws:kms"
      kms_master_key_id = var.kms_key_id
    }
  }
}

resource "aws_s3_bucket_public_access_block" "pab" {
  bucket = aws_s3_bucket.b.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "lc" {
  bucket = aws_s3_bucket.b.id
  rule {
    id = "expire-noncurrent"
    status = var.lifecycle_days > 0 ? "Enabled" : "Disabled"
    noncurrent_version_expiration {
      noncurrent_days = var.lifecycle_days
    }
  }
}

output "bucket" { value = aws_s3_bucket.b.id }
output "arn"    { value = aws_s3_bucket.b.arn }