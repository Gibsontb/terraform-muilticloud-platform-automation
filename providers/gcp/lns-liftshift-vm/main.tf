# ============================================================
# Author: TGibson
# File: providers/gcp/lns-liftshift-vm/main.tf
# Repo: multicloud-terraform-platform
# Version: 1.6
# Date: 2025-09-08
# ============================================================

terraform {
 required_providers { google = { source = "hashicorp/google", version = "~> 5.0" } }
}
provider "google" { project = var.project, region = var.region }

module "vpc" {
 source = "../../../modules/network/gcp-vpc"
 name = var.name
 subnets = [
 { name = "edge", ip_cidr_range = var.subnet_edge, region = var.region },
 { name = "app", ip_cidr_range = var.subnet_app, region = var.region },
 ]
}

data "google_compute_image" "os" {
 family = "ubuntu-2204-lts"
 project = "ubuntu-os-cloud"
}

module "vm" {
 source = "../../../modules/compute/gcp-vm"
 name = "${var.name}-app01"
 zone = var.zone
 subnet = module.vpc.subnet_self_links["app"]
 machine_type = var.machine_type
 image_self_link = data.google_compute_image.os.self_link
 disk_size_gb = 50
}