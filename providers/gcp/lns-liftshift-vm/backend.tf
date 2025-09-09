# ============================================================
# Author: TGibson
# File: providers/gcp/lns-liftshift-vm/backend.tf
# Repo: multicloud-terraform-platform
# Version: 1.4
# Date: 2025-09-09
# ============================================================

terraform {
 backend "gcs" {
 bucket = "tg-terraform-state"
 prefix = "gcp/lns-liftshift-vm"
 }
}