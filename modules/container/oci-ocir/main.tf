# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/container/oci-ocir/main.tf
# Version: 1.8
# Date: 2025-09-02
# ============================================================

variable "compartment_ocid" { type = string }
variable "name" { type = string }
variable "is_public" { type = bool, default = false }
# OCI Artifacts: Container Repository
resource "oci_artifacts_container_repository" "repo" {
  compartment_id = var.compartment_ocid
  display_name   = var.name
  is_public      = var.is_public
}
output "id" { value = oci_artifacts_container_repository.repo.id }