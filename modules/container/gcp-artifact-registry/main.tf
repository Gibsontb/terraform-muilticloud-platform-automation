# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/container/gcp-artifact-registry/main.tf
# Version: 1.6
# Date: 2025-09-03
# ============================================================

variable "project" { type = string }
variable "location" { type = string } # e.g. us
variable "repo_id" { type = string }
resource "google_artifact_registry_repository" "r" {
  project  = var.project
  location = var.location
  repository_id = var.repo_id
  format = "DOCKER"
}
output "repository" { value = google_artifact_registry_repository.r.name }