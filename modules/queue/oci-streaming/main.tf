# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/queue/oci-streaming/main.tf
# Version: 9.0
# Date: 2025-08-27
# ============================================================
variable "name" { type = string }
variable "compartment_ocid" { type = string }
variable "partitions" { type = number, default = 1 }
variable "retention_in_hours" { type = number, default = 24 }

resource "oci_streaming_stream" "s" {
  name               = var.name
  compartment_id     = var.compartment_ocid
  partitions         = var.partitions
  retention_in_hours = var.retention_in_hours
  stream_pool_id     = null
}

output "id" { value = oci_streaming_stream.s.id }