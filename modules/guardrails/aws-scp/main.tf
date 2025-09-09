# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/guardrails/aws-scp/main.tf
# Version: 3.2
# Date: 2025-08-26
# ============================================================
terraform { required_providers { aws={ source="hashicorp/aws" } } }
resource "aws_organizations_policy" "p" { name="guardrails-s3" type="SERVICE_CONTROL_POLICY" content="{\"Version\":\"2012-10-17\",\"Statement\":[]}" }