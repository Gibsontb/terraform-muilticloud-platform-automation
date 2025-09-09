# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/gcp/stage/k8s-cluster/terragrunt.hcl
# Version: 4.6
# Date: 2025-08-21
# ============================================================
remote_state {
  backend  = "gcs"
  generate = { path = "backend.tf", if_exists = "overwrite" }
  config   = { bucket = "tg-terraform-state", prefix = "gcp/stage/k8s-cluster" }
}
terraform {
  source = "../../../../../providers/gcp/k8s-cluster"
}
inputs = {
  "name": "gcp-stage-k8s",
  "project": "CHANGE_ME_PROJECT",
  "region": "us-central1",
  "network": "default",
  "subnetwork": "default"
}