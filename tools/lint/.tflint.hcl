# ============================================================
# Author: TGibson
# File: tools/lint/.tflint.hcl
# Repo: multicloud-terraform-platform
# Version: 1.8
# Date: 2025-08-24
# ============================================================

plugin "aws" {
 enabled = true
 version = "0.33.0"
 source = "github.com/terraform-linters/tflint-ruleset-aws"
}
plugin "azurerm" {
 enabled = true
 version = "0.23.1"
 source = "github.com/terraform-linters/tflint-ruleset-azurerm"
}
plugin "google" {
 enabled = true
 version = "0.27.0"
 source = "github.com/terraform-linters/tflint-ruleset-google"
}