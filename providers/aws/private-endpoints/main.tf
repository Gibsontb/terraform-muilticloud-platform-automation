# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/private-endpoints/main.tf
# Version: 2.2
# Date: 2025-08-28
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "tags" { source = "../../modules/standards/tags"; org=var.org; env=var.env; app=var.app }
module "vpce" {
  source = "../../modules/private/aws-endpoints"
  vpc_id = var.vpc_id
  subnet_ids = var.subnet_ids
  services = var.services
  enable_gateway = var.enable_gateway
  labels = module.tags.tags
}
output "interface_endpoint_ids" { value = module.vpce.interface_endpoint_ids }