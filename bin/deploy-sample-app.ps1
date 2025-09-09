# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/deploy-sample-app.ps1
# Version: 2.2
# Date: 2025-08-23
# ============================================================
$root = Split-Path -Parent $PSScriptRoot
helm upgrade --install sample-app "$root/charts/sample-app" --namespace sample --create-namespace
kubectl -n sample get svc sample-app -o wide