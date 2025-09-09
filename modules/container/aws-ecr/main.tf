# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/container/aws-ecr/main.tf
# Version: 1.2
# Date: 2025-09-05
# ============================================================

variable "name" { type = string }
resource "aws_ecr_repository" "repo" {
  name = var.name
  image_scanning_configuration { scan_on_push = true }
  encryption_configuration { encryption_type = "AES256" }
  force_delete = true
}
output "repository_url" { value = aws_ecr_repository.repo.repository_url }