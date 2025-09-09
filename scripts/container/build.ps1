# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/container/build.ps1
# Version: 5.4
# Date: 2025-09-08
# ============================================================
param(
  [Parameter(Mandatory=$true)][ValidateSet('aws','azure','gcp','oci')] [string]$Cloud,
  [Parameter(Mandatory=$true)][string]$Repo,
  [Parameter(Mandatory=$true)][string]$Tag,
  [string]$PathCtx = "."
)
docker build -t "$Repo:$Tag" $PathCtx
switch ($Cloud) {
  'aws'   { aws ecr get-login-password | docker login --username AWS --password-stdin ($Repo.Split('/')[0]) }
  'azure' { $acr=($Repo.Split('.')[0]); az acr login --name $acr }
  'gcp'   { gcloud auth configure-docker --quiet }
  'oci'   { Write-Host "Login to OCIR with 'docker login <region>.ocir.io' beforehand." }
}
docker push "$Repo:$Tag"