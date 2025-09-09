# ============================================================
# Author: TGibson
# File: modules/storage/aws-s3/main.tf
# Repo: multicloud-terraform-platform
# Version: 4.2
# Date: 2025-09-09
# ============================================================
resource "aws_s3_bucket" "this" { bucket = var.name }