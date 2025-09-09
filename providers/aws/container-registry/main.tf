# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/container-registry/main.tf
# Version: 5.4
# Date: 2025-08-23
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "ecr" { source = "../../modules/container/aws-ecr" name = var.name }
output "repository_url" { value = module.ecr.repository_url }