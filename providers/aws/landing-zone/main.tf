# ============================================================
# Author: TGibson
# File: providers/aws/landing-zone/main.tf
# Repo: multicloud-terraform-platform
# Version: 8.2
# Date: 2025-09-08
# ============================================================

terraform {
 required_version = ">= 1.7"
 required_providers {
 aws = { source = "hashicorp/aws", version = "~> 5.0" }
 }
 # Copy backend-s3.tf. to backend.tf and fill values
}

provider "aws" {
 region = var.region
}

module "vpc" {
 source = "../../../modules/network/aws-vpc"
 name = var.name
 cidr_block = var.cidr_block
 az_count = var.az_count
 enable_nat_gateway = true
 private_subnet_tags = { tier = "app" }
 public_subnet_tags = { tier = "edge" }
}

module "iam_baseline" {
 source = "../../../modules/security/aws-iam-baseline"
 name = var.name
}

output "vpc_id" { value = module.vpc.vpc_id }