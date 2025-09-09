# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/dev/k8s-cluster/terragrunt.hcl
# Version: 1.8
# Date: 2025-09-04
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/dev/k8s-cluster" }
}
terraform {
  source = "../../../../../providers/gcp/k8s-cluster"
}
inputs = {
  "name": "gcp-dev-k8s",
  "project": "CHANGE_ME_PROJECT",
  "region": "us-central1",
  "network": "default",
  "subnetwork": "default"
}