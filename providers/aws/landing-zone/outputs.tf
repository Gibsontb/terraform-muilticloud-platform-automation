# ============================================================
# Author: TGibson
# File: providers/aws/landing-zone/outputs.tf
# Repo: multicloud-terraform-platform
# Version: 8.4
# Date: 2025-09-07
# ============================================================

output "private_subnets" { value = module.vpc.private_subnet_ids }
output "public_subnets" { value = module.vpc.public_subnet_ids }