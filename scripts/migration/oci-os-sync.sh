# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/migration/oci-os-sync.sh
# Version: 8.4
# Date: 2025-08-24
# ============================================================
#!/usr/bin/env bash
# Requires: OCI CLI configured
# Usage: scripts/migration/oci-os-sync.sh <src> <dst>
oci os object bulk-upload --src-dir "$1" --bucket-name "$2"