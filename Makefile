
# ============================================================
# Author: TGibson
# File: Makefile
# Repo: multicloud-terraform-platform
# Version: 5.2
# Date: 2025-08-19
# ============================================================

# Usage:
#   make DIR=providers/aws/landing-zone init|plan|apply|destroy
#   (DIR defaults to providers/aws/landing-zone)

DIR ?= providers/aws/landing-zone

.PHONY: fmt init validate plan apply destroy output clean

fmt:
	terraform -chdir=$(DIR) fmt -recursive

init:
	terraform -chdir=$(DIR) init -input=false

validate:
	terraform -chdir=$(DIR) validate

plan: init
	terraform -chdir=$(DIR) plan -input=false -out=$(shell basename $(DIR)).tfplan

apply:
	terraform -chdir=$(DIR) apply -input=false -auto-approve $(shell basename $(DIR)).tfplan || terraform -chdir=$(DIR) apply -input=false -auto-approve

destroy:
	terraform -chdir=$(DIR) destroy -input=false -auto-approve

output:
	terraform -chdir=$(DIR) output

clean:
	rm -f $(shell basename $(DIR)).tfplan

.PHONY: validate-modules
validate-modules:
	@echo "Validating modules/*/*..."
	@for d in $(shell ls -d modules/*/* 2>/dev/null || true); do \	  echo "==> $$d"; \	  terraform -chdir=$$d init -backend=false -input=false >/dev/null 2>&1 || true; \	  terraform -chdir=$$d validate || true; \	done