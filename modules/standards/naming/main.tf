# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/standards/naming/main.tf
# Version: 3.4
# Date: 2025-08-14
# ============================================================
locals {
  parts = compact([
    var.org,
    var.env,
    var.app,
    var.component,
    var.region_suffix ? var.region_suffix : null,
  ])
  base = join("-", local.parts)
}

output "resource_name" { value = local.base }
output "prefix"       { value = "${local.base}-" }