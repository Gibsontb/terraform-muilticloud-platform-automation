# ============================================================
# Author: TGibson
# File: modules/security/gcp-iam-baseline/main.tf
# Repo: multicloud-terraform-platform
# Version: 2.6
# Date: 2025-08-18
# ============================================================

resource "google_project_iam_member" "viewer" {
 project = var.project
 role = "roles/viewer"
 member = "group:${var.group_email}"
}