# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/kube-login.ps1
# Version: 2.6
# Date: 2025-08-21
# ============================================================
param(
  [Parameter(Mandatory=$true)][ValidateSet('aws','azure','gcp','oci')] [string]$Cloud,
  [string]$Name,
  [string]$Arg2
)
switch ($Cloud) {
  'aws'   { aws eks update-kubeconfig --name $Name --region $Arg2 }
  'azure' { az aks get-credentials --name $Name --resource-group $Arg2 --overwrite-existing }
  'gcp'   { gcloud container clusters get-credentials $Name --region $Arg2 }
  'oci'   { oci ce cluster create-kubeconfig --cluster-id $Name --file "$HOME/.kube/config" --region $env:OCI_REGION --token-version 2.0.0 --kube-endpoint PUBLIC_ENDPOINT }
}
kubectl cluster-info