# ============================================================
# Author: TGibson
# File: providers/gcp/backend-gcs.tf.template
# Repo: multicloud-terraform-platform
# Version: 6.0
# Date: 2025-08-28
# ============================================================

terraform {
  backend "gcs" {
    bucket  = "tg-terraform-state"
    prefix  = "gcp/landing-zone"
  }
}