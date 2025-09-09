# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/migration/gcp/m2vm-prereqs.sh
# Version: 7.8
# Date: 2025-08-27
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
echo "[GCP] Enabling APIs: compute.googleapis.com, vmmigration.googleapis.com"