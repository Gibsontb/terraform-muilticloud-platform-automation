# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/k8s-cluster/main.tf
# Version: 7.4
# Date: 2025-08-13
# ============================================================
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = ">= 5.0" }
  }
}
provider "aws" {
  region = var.region
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  # version = "~> 20.0"
  cluster_name    = var.name
  cluster_version = var.k8s_version
  vpc_id          = var.vpc_id
  subnet_ids      = var.subnet_ids

  eks_managed_node_groups = {
    default = {
      min_size     = var.node_min
      max_size     = var.node_max
      desired_size = var.node_desired
      instance_types = [var.node_instance_type]
    }
  }
  tags = var.labels
}

output "cluster_name"    { value = module.eks.cluster_name }
output "cluster_endpoint" { value = module.eks.cluster_endpoint }
output "oidc_provider"    { value = module.eks.oidc_provider }