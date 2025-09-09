# ============================================================
# Author: TGibson
# File: modules/compute/aws-ec2/variables.tf
# Repo: multicloud-terraform-platform
# Version: 8.0
# Date: 2025-08-13
# ============================================================

variable "name" { type = string }
variable "subnet_id" { type = string }
variable "instance_type" { type = string }
variable "ami_filter_name" { type = string }
variable "key_name" { type = string }
variable "security_group_ids" { type = list(string) }
variable "root_volume_size" { type = number default = 50 }

variable "labels" { type = map(string) default = {} }