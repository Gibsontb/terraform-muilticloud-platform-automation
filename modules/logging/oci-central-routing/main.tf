# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/logging/oci-central-routing/main.tf
# Version: 5.4
# Date: 2025-08-15
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}

variable "compartment_ocid"     { type = string }
variable "target_log_group_ocid"{ type = string }

# This is a placeholder scaffold; in practice you'd configure Service Connector Hub to route logs.
output "note" { value = "Create a Service Connector to forward logs to the central log group." }