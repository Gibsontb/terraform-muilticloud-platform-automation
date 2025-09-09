# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/guardrails/oci-iam-policy/main.tf
# Version: 3.8
# Date: 2025-08-23
# ============================================================
terraform { required_providers { oci={ source="oracle/oci" } } }
variable "compartment_ocid" { type=string }
variable "statements" { type=list(string) }
resource "oci_identity_policy" "guard" { compartment_id=var.compartment_ocid name="guardrails" statements=var.statements }