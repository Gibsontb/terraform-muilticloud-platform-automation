# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: providers/oci/k8s-cluster/Makefile
# Version: 7.2
# Date: 2025-08-11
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