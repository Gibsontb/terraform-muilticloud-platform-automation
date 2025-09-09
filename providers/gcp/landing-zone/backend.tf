# ============================================================
# Author: TGibson
# File: providers/gcp/landing-zone/backend.tf
# Repo: multicloud-terraform-platform
# Version: 8.4
# Date: 2025-08-16
# ============================================================

terraform {
 backend "gcs" {
 bucket = "tg-terraform-state"
 prefix = "gcp/landing-zone"
 }
}