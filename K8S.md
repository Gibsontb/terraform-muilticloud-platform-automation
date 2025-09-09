# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: K8S.md
# Version: 4.4
# Date: 2025-08-23
# ============================================================
# Stage 4 — Kubernetes & Containerization

## What you get
- Terraform stacks for **EKS/AKS/GKE/OKE** under `providers/*/k8s-cluster`
- Wizard support to generate `terraform.auto.tfvars` for each cloud
- `bin/kube-login` helpers to fetch kubeconfig
- A baseline Helm chart at `charts/app`
- Container build/push scripts: `scripts/container/build.sh|.ps1`
- Optional Helm deploy workflow `.github/workflows/k8s-deploy.yml`

## Create a cluster
```bash
bin/mcp --wizard   # choose <cloud> / <env> / k8s-cluster and answer prompts
bin/mcp --provider aws --env dev --stack k8s-cluster --terragrunt --yes
# or
./bin/mcp.ps1 -Provider azure -Env dev -Stack k8s-cluster -UseTerragrunt -Yes
```

## Get kubeconfig
```bash
bin/kube-login aws  <cluster-name> us-east-1
bin/kube-login azure <cluster-name> <resource-group>
bin/kube-login gcp <cluster-name> us-central1
bin/kube-login oci <cluster-ocid>
```

## Build and push an image
```bash
# Bash
scripts/container/build.sh --cloud aws --repo <acct>.dkr.ecr.us-east-1.amazonaws.com/app --tag v1 --path app

# PowerShell
./scripts/container/build.ps1 -Cloud azure -Repo myregistry.azurecr.io/app -Tag v1 -PathCtx app
```

## Deploy with Helm (local)
```bash
helm upgrade --install app charts/app -n default   --set image.repository=<repo>/app --set image.tag=v1
```

## Deploy with GitHub Actions
Use workflow **k8s-deploy** (workflow_dispatch) and provide inputs:
- `cloud`: aws|azure|gcp|oci
- `cluster`: cluster name (or OCID for OCI)
- `region_or_rg`: region (AWS/GCP) or resource group (Azure)
- `release`, `chart_path`, `namespace`, `image_repo`, `image_tag`

## Notes
- These stacks expect existing networking (VPC/VNet) — pass subnet IDs where required.
- For OCI backends, configure Terraform Cloud or an S3-compatible backend.
- Version pins can be added as you standardize on k8s releases per cloud.