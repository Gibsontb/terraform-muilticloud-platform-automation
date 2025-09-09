# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ORCHESTRATOR_PIPELINES.md
# Version: 5.8
# Date: 2025-08-16
# ============================================================
# Orchestrator Pipelines & Extras

## Pipelines
Use a single command to stand up a sensible baseline per cloud.

- AWS: landing-zone → private-endpoints → storage-object → storage-file → k8s-cluster → db-postgres → queue
- Azure: landing-zone → storage-object → storage-file → k8s-cluster → db-sql → queue
- GCP: landing-zone → storage-object → storage-file → k8s-cluster → db-postgres → queue
- OCI: landing-zone → storage-object → storage-file → k8s-cluster → db-autonomous → queue

## Guided extras
When `--extras` is enabled, after certain steps the orchestrator will offer:
- Private connectivity
- Replication
- Migration helpers

### CLI
```
bin/orchestrator --provider aws --env dev --pipeline --extras
```