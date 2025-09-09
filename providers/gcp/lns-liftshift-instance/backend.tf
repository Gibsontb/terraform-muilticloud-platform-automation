# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/lns-liftshift-instance/backend.tf
# Version: 1.0
# Date: 2025-08-12
# ============================================================
terraform {
  backend "gcs" {
    bucket  = "tg-terraform-state"
    prefix  = "gcp/lns-liftshift-instance"
  }
}