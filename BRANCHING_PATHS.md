# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: BRANCHING_PATHS.md
# Version: 3.4
# Date: 2025-08-28
# ============================================================
# Branching migration paths

The migration wizard now supports four paths:

- **vm-liftshift**: provision landing zone + private connectivity + file storage, then VM compute stack per cloud.
- **containerize**: landing zone + private connectivity (if needed) + container registry + Kubernetes cluster.
- **db-only**: landing zone + managed DB + (optional) DB migration service hooks (AWS DMS, Azure DBMI; scripts for GCP/OCI).
- **mixed**: falls back to the baseline storage-first sequence; you can add extras as needed.

## Container registries
Stacks:
- AWS: `providers/aws/container-registry` (ECR)
- Azure: `providers/azure/container-registry` (ACR)
- GCP: `providers/gcp/container-registry` (Artifact Registry)
- OCI: `providers/oci/container-registry` (OCIR)

Build & push helpers under `scripts/containers/*`.

## Database migration
- AWS DMS stack: `providers/aws/db-migration` (replication instance + endpoints + task)
- Azure DB Migration Service stack: `providers/azure/db-migration`
- GCP/OCI helper scripts in `scripts/db-migration/`

The wizard auto-writes tfvars for these when you pick **db-only**.