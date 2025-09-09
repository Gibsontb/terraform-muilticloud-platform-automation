# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: terragrunt/live/aws/dev/lns-liftshift-ec2/terragrunt.hcl
# Version: 2.0
# Date: 2025-08-15
# ============================================================

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite"
  }
  config = {
    bucket         = "tg-terraform-state"
    key            = "aws/dev/lns-liftshift-ec2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tg-terraform-locks"
    encrypt        = true
  }
}

terraform {
  source = "../../../../../providers/aws/lns-liftshift-ec2"
}

inputs =   {"name": "tg-aws-lns", "region": "us-east-1", "cidr_block": "10.1.0.0/16", "instance_type": "t3.large", "ami_filter_name": "amzn2-ami-hvm-*-x86_64-gp2", "key_name": "my-keypair"}