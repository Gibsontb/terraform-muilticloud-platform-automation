# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: .github/scripts/detect-cloud.sh
# Version: 1.2
# Date: 2025-09-08
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
# Given a providers/<cloud>/<stack> dir path, emit cloud id (aws|azure|gcp|oci)
dir="$1"
cloud=$(echo "$dir" | awk -F/ '{print $2}')
echo "$cloud"