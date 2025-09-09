# ============================================================
# Author: TGibson
# File: modules/security/oci-iam-baseline/main.tf
# Repo: multicloud-terraform-platform
# Version: 3.0
# Date: 2025-08-16
# ============================================================

resource "oci_identity_policy" "policy" {
 compartment_id = var.compartment_ocid
 name = "${var.name}-ro-policy"
 description = "Read-only baseline policy"
 statements = [
 "Allow group ReadOnlyGroup to read all-resources in compartment target-compartment"
 ]
}