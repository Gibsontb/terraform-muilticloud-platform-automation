# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ci/gcp-oidc/main.tf
# Version: 4.4
# Date: 2025-08-31
# ============================================================
terraform { required_providers { google = { source = "hashicorp/google" } } }
provider "google" {}
variable "project" { type = string }
variable "pool_id" { type = string }
variable "provider_id" { type = string }
variable "repo" { type = string }
variable "service_account" { type = string }
resource "google_iam_workload_identity_pool" "pool" {
  project                   = var.project
  workload_identity_pool_id = var.pool_id
  display_name              = "github"
}
resource "google_iam_workload_identity_pool_provider" "prov" {
  project                            = var.project
  workload_identity_pool_id          = google_iam_workload_identity_pool.pool.workload_identity_pool_id
  workload_identity_pool_provider_id = var.provider_id
  display_name                       = "github-oidc"
  oidc { issuer_uri = "https://token.actions.githubusercontent.com" }
  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.repository" = "assertion.repository"
    "attribute.ref"        = "assertion.ref"
  }
}
resource "google_service_account_iam_member" "bind" {
  service_account_id = var.service_account
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/projects/${var.project}/locations/global/workloadIdentityPools/${var.pool_id}/attribute.repository/${var.repo}"
}