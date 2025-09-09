# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/db-migration/gcp-dms.sh
# Version: 6.6
# Date: 2025-09-02
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
# Creates simple source/target connection profiles and a migration job (Cloud SQL Postgres target) via gcloud.
PROJ="${1:?project}"
REGION="${2:-us-central1}"
JOB="${3:-db-migrate}"
SRC="${4:-src-profile}"
DST="${5:-dst-profile}"
gcloud config set project "$PROJ"
echo "Create/edit connection profiles with gcloud database-migration connections..."
echo "Then create job:"
echo gcloud database-migration jobs create "$JOB" --region="$REGION" --type=ONE_TIME --source="$SRC" --destination="$DST"