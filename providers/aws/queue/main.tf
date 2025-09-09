# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/aws/queue/main.tf
# Version: 2.8
# Date: 2025-08-25
# ============================================================
terraform { required_providers { aws = { source = "hashicorp/aws" } } }
provider "aws" { region = var.region }
module "q" { source = "../../modules/queue/aws-sqs" name = var.name fifo = var.fifo }
output "url" { value = module.q.url }