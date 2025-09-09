# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/private-psc/main.tf
# Version: 2.4
# Date: 2025-09-04
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" { project = var.project; region = var.region }
module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }
module "psc" {
  source = "../../modules/private/gcp-psc"
  psc_consumer_forwarding_rule_name = var.name
  network    = var.network
  subnetwork = var.subnetwork
  region     = var.region
  target_service = var.target_service
}
output "psc_forwarding_rule" { value = module.psc.psc_forwarding_rule }