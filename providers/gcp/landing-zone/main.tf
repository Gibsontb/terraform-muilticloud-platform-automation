# ============================================================
# Author: TGibson
# File: providers/gcp/landing-zone/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.6
# Date: 2025-08-15
# ============================================================

terraform {
 required_version = ">= 1.7"
 required_providers {
 google = { source = "hashicorp/google", version = "~> 5.0" }
 }
}

provider "google" {
 project = var.project
 region = var.region
}

module "vpc" {
 source = "../../../modules/network/gcp-vpc"
 name = var.name
 subnets = [
 { name = "edge", ip_cidr_range = var.subnet_edge, region = var.region },
 { name = "app", ip_cidr_range = var.subnet_app, region = var.region },
 ]
}

module "iam" {
 source = "../../../modules/security/gcp-iam-baseline"
 project = var.project
 name = var.name
}