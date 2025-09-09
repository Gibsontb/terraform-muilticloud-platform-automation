# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/gcp-vpc/main.tf
# Version: 6.8
# Date: 2025-09-07
# ============================================================
locals { name = var.name }

resource "google_compute_network" "vpc" {
  name                    = "${var.name}-vpc"
  auto_create_subnetworks = false
  routing_mode            = "GLOBAL"
}

resource "google_compute_subnetwork" "edge" {
  name          = "${var.name}-edge"
  ip_cidr_range = var.subnet_edge
  region        = var.region
  network       = google_compute_network.vpc.self_link
  private_ip_google_access = true
  log_config { metadata = "INCLUDE_ALL_METADATA" }
}

resource "google_compute_subnetwork" "app" {
  name          = "${var.name}-app"
  ip_cidr_range = var.subnet_app
  region        = var.region
  network       = google_compute_network.vpc.self_link
  private_ip_google_access = true
  log_config { metadata = "INCLUDE_ALL_METADATA" }
}

resource "google_compute_router" "router" {
  name    = "${var.name}-router"
  network = google_compute_network.vpc.name
  region  = var.region
}

resource "google_compute_router_nat" "nat" {
  name                               = "${var.name}-nat"
  router                             = google_compute_router.router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  subnetwork {
    name                    = google_compute_subnetwork.app.name
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.name}-allow-ssh"
  network = google_compute_network.vpc.name
  allow { protocol = "tcp" ports = ["22"] }
  source_ranges = ["0.0.0.0/0"]
  direction     = "INGRESS"
}

output "network"        { value = google_compute_network.vpc.name }
output "subnet_edge"    { value = google_compute_subnetwork.edge.name }
output "subnet_app"     { value = google_compute_subnetwork.app.name }