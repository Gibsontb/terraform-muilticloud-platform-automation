# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: MIGRATION_FLOW.md
# Version: 5.0
# Date: 2025-08-20
# ============================================================
# Migration-first Orchestrator

When you start the orchestrator **with no arguments**, it will:
1) **Detect** which cloud CLIs you're authenticated to (aws/az/gcloud/oci).
2) **Pick** the logged-in provider (prompt if multiple).
3) Walk you through a **Q&A migration survey** (env, region, CIDR, subnets, data size, downtime).
4) **Generate tfvars** for the required stacks.
5) **Run** the migration pipeline for that cloud (landing zone → private connectivity → storage ...).
6) Offer **data transfer/replication** helpers.

## CLI
- Default detection+migration:
```
bin/orchestrator            # Linux/macOS
./bin/orchestrator.ps1      # Windows
```
- Force migrate mode explicitly:
```
bin/orchestrator --migrate
```

You can still use `--provider/--env/--stack` or `--pipeline --extras` as before.

## Provider-specific prompts
- **AWS**: optional CLI profile (used for context only).
- **Azure**: resource group base name (used by landing zone).
- **GCP**: **project ID** (no placeholders used).
- **OCI**: **compartment OCID** (used across stacks).