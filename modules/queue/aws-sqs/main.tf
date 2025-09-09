# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/queue/aws-sqs/main.tf
# Version: 8.4
# Date: 2025-08-30
# ============================================================
variable "name" { type = string }
variable "fifo" { type = bool, default = false }
resource "aws_sqs_queue" "q" {
  name                        = var.fifo ? "${var.name}.fifo" : var.name
  fifo_queue                  = var.fifo
  content_based_deduplication = var.fifo
}
output "url" { value = aws_sqs_queue.q.id }