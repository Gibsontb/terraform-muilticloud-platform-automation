# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/queue/gcp-pubsub/main.tf
# Version: 8.8
# Date: 2025-08-28
# ============================================================
variable "name" { type = string }
variable "project" { type = string }
resource "google_pubsub_topic" "t" { name = var.name }
output "topic" { value = google_pubsub_topic.t.name }