# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/container-registry/main.tf
# Version: 6.4
# Date: 2025-08-26
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }
module "ar" { source = "../../modules/container/gcp-artifact-registry" project = var.project location = var.location repo_id = var.repo_id }
output "repository" { value = module.ar.repository }