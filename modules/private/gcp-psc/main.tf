# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/private/gcp-psc/main.tf
# Version: 8.0
# Date: 2025-09-01
# ============================================================
variable "psc_consumer_forwarding_rule_name" { type = string }
variable "network"   { type = string }
variable "subnetwork"{ type = string }
variable "region"    { type = string }
variable "target_service" { type = string } # projects/<num>/regions/<region>/services/<svc>

resource "google_compute_forwarding_rule" "psc" {
  name                  = var.psc_consumer_forwarding_rule_name
  region                = var.region
  network               = var.network
  subnetwork            = var.subnetwork
  load_balancing_scheme = ""
  target                = var.target_service
  purpose               = "PRIVATE_SERVICE_CONNECT"
  ip_protocol           = "TCP"
  ports                 = ["443"]
}

output "psc_forwarding_rule" { value = google_compute_forwarding_rule.psc.id }