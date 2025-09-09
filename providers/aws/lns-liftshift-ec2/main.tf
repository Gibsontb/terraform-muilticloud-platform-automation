# ============================================================
# Author: TGibson
# File: providers/aws/lns-liftshift-ec2/main.tf
# Repo: multicloud-terraform-platform
# Version: 1.2
# Date: 2025-09-02
# ============================================================

terraform {
 required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
}

provider "aws" { region = var.region }

module "vpc" {
 source = "../../../modules/network/aws-vpc"
 name = var.name
 cidr_block = var.cidr_block
 az_count = 2
 enable_nat_gateway = true
}

module "vm" {
 source = "../../../modules/compute/aws-ec2"
 name = "${var.name}-app01"
 subnet_id = module.vpc.private_subnet_ids[0]
 instance_type = var.instance_type
 ami_filter_name = var.ami_filter_name
 key_name = var.key_name
 security_group_ids = [module.vpc.default_sg_id]
 root_volume_size = 50
}