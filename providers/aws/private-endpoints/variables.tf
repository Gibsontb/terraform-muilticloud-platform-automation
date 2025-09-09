# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/private-endpoints/variables.tf
# Version: 2.4
# Date: 2025-08-27
# ============================================================
variable "org" { type = string, default = "org" }
variable "env" { type = string, default = "dev" }
variable "app" { type = string, default = "platform" }
variable "region" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "services" { type = list(string), default = ["ecr.api","ecr.dkr","ssm","ssmmessages","ec2messages","logs","monitoring","sts"] }
variable "enable_gateway" { type = bool, default = true }