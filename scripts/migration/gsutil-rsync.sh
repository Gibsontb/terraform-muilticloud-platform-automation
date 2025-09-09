# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/migration/gsutil-rsync.sh
# Version: 8.0
# Date: 2025-08-26
# ============================================================
#!/usr/bin/env bash
# Requires: gsutil configured
gsutil -m rsync -r "$1" "$2"