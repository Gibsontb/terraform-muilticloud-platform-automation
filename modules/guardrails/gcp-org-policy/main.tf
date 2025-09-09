# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/guardrails/gcp-org-policy/main.tf
# Version: 3.6
# Date: 2025-08-24
# ============================================================
terraform { required_providers { google={ source="hashicorp/google" } } }
resource "google_project_organization_policy" "oslogin" { project=var.project constraint="constraints/compute.requireOsLogin" boolean_policy{enforced=true} }
variable "project" { type=string }