# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/gcp/k8s-cluster/Makefile
# Version: 7.4
# Date: 2025-08-21
# ============================================================
.PHONY: init plan apply destroy
init:
	terraform init -input=false
plan:
	terraform plan -input=false -out=tfplan
apply:
	terraform apply -auto-approve tfplan
destroy:
	terraform destroy -auto-approve