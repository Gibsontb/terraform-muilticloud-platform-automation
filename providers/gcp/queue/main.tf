# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/queue/main.tf
# Version: 3.0
# Date: 2025-09-01
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project }
module "q" { source = "../../modules/queue/gcp-pubsub" name = var.name project = var.project }
output "topic" { value = module.q.topic }