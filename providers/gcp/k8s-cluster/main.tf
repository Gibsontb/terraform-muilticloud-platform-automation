# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/k8s-cluster/main.tf
# Version: 7.8
# Date: 2025-08-19
# ============================================================
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = { source = "hashicorp/google", version = ">= 5.0" }
  }
}
provider "google" {
  project = var.project
  region  = var.region
}

resource "google_container_cluster" "gke" {
  name     = var.name
  location = var.region
  networking_mode = "VPC_NATIVE"
  remove_default_node_pool = true
  initial_node_count = 1
  release_channel { channel = "REGULAR" }
  cluster_autoscaling { enabled = true }
  network    = var.network
  subnetwork = var.subnetwork
  ip_allocation_policy {}
  resource_labels = var.labels
}

resource "google_container_node_pool" "default" {
  name       = "default"
  cluster    = google_container_cluster.gke.name
  location   = var.region
  node_count = var.node_count
  node_config {
    machine_type = var.machine_type
    labels       = var.labels
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}

output "cluster_name" { value = google_container_cluster.gke.name }