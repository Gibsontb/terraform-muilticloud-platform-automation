
# ============================================================
# Author: TGibson
# File: providers/azure/lns-liftshift-vm/Makefile
# Repo: multicloud-terraform-platform
# Version: 1.4
# Date: 2025-08-21
# ============================================================

# One-liners:
#   make init | make plan | make apply | make destroy

.PHONY: fmt init validate plan apply destroy output

fmt:
	terraform fmt -recursive

init:
	terraform init -input=false

validate:
	terraform validate

plan: init
	terraform plan -input=false -out=tfplan

apply:
	terraform apply -input=false -auto-approve tfplan || terraform apply -input=false -auto-approve

destroy:
	terraform destroy -input=false -auto-approve

output:
	terraform output