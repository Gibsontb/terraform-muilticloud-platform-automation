# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: CI-CD.md
# Version: 3.8
# Date: 2025-08-26
# ============================================================

# CI/CD for Multicloud Terraform

## Overview
We use GitHub Actions under `.github/workflows/` to validate, plan, and apply across **AWS, Azure, GCP, OCI**.

### Workflows
- `terraform-pr.yml` — runs on Pull Requests:
  - Detects changed roots under `providers/<cloud>/<stack>`.
  - Runs `fmt`, `init`, `validate`, **tflint**, **tfsec**, **checkov**.
  - Creates a **plan** per changed root, uploads it as an artifact, and comments a summary on the PR.
- `terraform-apply.yml` — **manual** apply per root (`workflow_dispatch`):
  - Input `dir` (e.g., `providers/aws/landing-zone`).
  - Uses **OIDC** to authenticate to the right cloud (if configured).
  - Re-plans and applies (auto-approve optional).
- `terraform-drift.yml` — weekly drift detection:
  - Iterates all roots under `providers/*/*`, runs plan with `-detailed-exitcode`.
  - Uploads artifacts and opens an issue if drift is detected.

## Cloud Authentication (OIDC)
Set GitHub **Repository Variables** (or **Secrets**) to enable cloud logins from CI.

### AWS
- `AWS_ROLE_TO_ASSUME` — IAM Role ARN that trusts `token.actions.githubusercontent.com`.
- `AWS_REGION` — default region for CI (e.g., `us-east-1`).

### Azure
- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`
Grant the federated credentials for your repo to the App registration.

### GCP
- `GCP_WORKLOAD_IDENTITY_PROVIDER` — resource name of the WIF provider.
- `GCP_SERVICE_ACCOUNT` — email of the service account to impersonate.

### OCI
- Use env vars/secrets or a self-hosted runner with `~/.oci/config` until OIDC is configured.

## Usage
- Open a PR → CI will plan any changed stacks and comment summaries.
- Review, then run **Apply** (workflow dispatch) with `dir: providers/<cloud>/<stack>`.
- Nightly or weekly drift checks keep things healthy.