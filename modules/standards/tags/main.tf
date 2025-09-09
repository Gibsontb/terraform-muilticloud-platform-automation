# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/standards/tags/main.tf
# Version: 3.8
# Date: 2025-08-12
# ============================================================
locals {
  all = merge(
    {
      org = var.org
      env = var.env
      app = var.app
      owner = var.owner
    },
    var.extra
  )
}

output "tags"   { value = local.all }
output "labels" { value = local.all } # gcp