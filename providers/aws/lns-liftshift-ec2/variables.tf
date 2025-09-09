# ============================================================
# Author: TGibson
# File: providers/aws/lns-liftshift-ec2/variables.tf
# Repo: multicloud-terraform-platform
# Version: 1.6
# Date: 2025-08-31
# ============================================================

variable "name" { type = string }
variable "region" { type = string }
variable "cidr_block" { type = string }
variable "instance_type" { type = string default = "t3.large" }
variable "ami_filter_name" { type = string default = "amzn2-ami-hvm-*-x86_64-gp2" }
variable "key_name" { type = string }