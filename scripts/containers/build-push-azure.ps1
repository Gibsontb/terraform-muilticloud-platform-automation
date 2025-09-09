# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/containers/build-push-azure.ps1
# Version: 6.0
# Date: 2025-09-05
# ============================================================
param([Parameter(Mandatory=$true)][string]$LoginServer, [string]$Image="web", [string]$Tag="latest")
az acr login --name $LoginServer.Split('.')[0]
docker build -t "$Image:$Tag" .
docker tag "$Image:$Tag" "$LoginServer/$Image:$Tag"
docker push "$LoginServer/$Image:$Tag"
Write-Output "pushed: $LoginServer/$Image:$Tag"