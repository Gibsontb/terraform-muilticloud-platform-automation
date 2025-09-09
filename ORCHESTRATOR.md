# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ORCHESTRATOR.md
# Version: 5.6
# Date: 2025-08-17
# ============================================================
# Stage 5 — Orchestrator (CLI + optional HTML GUI)

The orchestrator drives end-to-end flows across **AWS, Azure, GCP, OCI** by:
1) detecting active cloud logins,
2) asking Q&A (CLI) or accepting JSON (CLI/GUI),
3) writing `terraform.auto.tfvars` for the chosen stack, and
4) invoking the repo's `bin/mcp` (or `mcp.ps1`) to run Terragrunt/Terraform.

## CLI
```bash
# interactive survey
bin/orchestrator --provider aws --env dev --stack landing-zone

# non-interactive (inputs via JSON file)
bin/orchestrator --provider gcp --env stage --stack k8s-cluster --input inputs.json --no-run
```

## HTML GUI (local)
```bash
python -m pip install -r orchestrator/requirements.txt
bin/orchestrator serve
# open http://127.0.0.1:5080
```
Fill the form with JSON inputs and submit. The server writes `terraform.auto.tfvars` and triggers the run.

## How it chooses defaults
`orchestrator/core.py` sets sane defaults per provider/stack. You can override any value in the survey or via JSON.

## Where files go
`providers/<cloud>/<stack>/terraform.auto.tfvars`

## Notes
- Windows is fully supported via `bin/orchestrator.ps1`.
- If no cloud login is detected, you can still generate tfvars; applies may fail until you log in.
- No filenames contain the word “template” or “template.”