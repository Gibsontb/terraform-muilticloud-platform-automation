# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/orchestrator.ps1
# Version: 3.6
# Date: 2025-08-16
# ============================================================
param([switch]$Serve)
if ($Serve) {
  python orchestrator/server.py
} else {
  python orchestrator/cli.py @args
}