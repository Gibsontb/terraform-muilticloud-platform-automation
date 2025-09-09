# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/db-postgres/main.tf
# Version: 6.6
# Date: 2025-08-17
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "db" {
  source = "../../modules/db/aws-rds-postgres"
  name = var.name
  engine_version = var.engine_version
  instance_class = var.instance_class
  username = var.username
  password = var.password
  subnet_ids = var.subnet_ids
  vpc_security_group_ids = var.vpc_security_group_ids
  allocated_storage = var.allocated_storage
}
output "endpoint" { value = module.db.endpoint }