# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/db-migration/main.tf
# Version: 6.0
# Date: 2025-08-20
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "dms" {
  source = "../../modules/db-migration/aws-dms"
  replication_instance_class = var.replication_instance_class
  replication_instance_allocated_storage = var.replication_instance_allocated_storage
  replication_subnet_group_id = var.replication_subnet_group_id
  vpc_security_group_ids = var.vpc_security_group_ids
  source_engine = var.source_engine
  target_engine = var.target_engine
  source_endpoint = var.source_endpoint
  target_endpoint = var.target_endpoint
}