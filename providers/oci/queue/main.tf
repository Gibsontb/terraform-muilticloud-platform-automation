# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/queue/main.tf
# Version: 2.6
# Date: 2025-08-23
# ============================================================
terraform { required_providers { oci = { source = "oracle/oci" } } }
provider "oci" {}
module "q" { source = "../../modules/queue/oci-streaming" name = var.name compartment_ocid = var.compartment_ocid }
output "id" { value = module.q.id }