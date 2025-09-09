
# ============================================================
# Author: TGibson
# File: bootstrap/oci/state/Makefile
# Repo: multicloud-terraform-platform
# Version: 6.8
# Date: 2025-08-30
# ============================================================

.PHONY: init plan apply destroy

init:
	terraform init -input=false

plan: init
	terraform plan -input=false -out=tfplan

apply:
	terraform apply -input=false -auto-approve tfplan || terraform apply -input=false -auto-approve

destroy:
	terraform destroy -input=false -auto-approve