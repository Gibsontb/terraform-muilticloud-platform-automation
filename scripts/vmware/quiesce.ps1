# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/vmware/quiesce.ps1
# Version: 1.0
# Date: 2025-08-20
# ============================================================
param(
  [Parameter(Mandatory=$true)][string]$VCenter,
  [Parameter(Mandatory=$true)][string]$User,
  [Parameter(Mandatory=$true)][string]$Password,
  [Parameter(Mandatory=$true)][string]$VmName,
  [string]$SnapName = "pre-migration"
)
$env:GOVC_URL = $VCenter
$env:GOVC_USERNAME = $User
$env:GOVC_PASSWORD = $Password
$env:GOVC_INSECURE = "1"
# Create a quiesced snapshot (requires VMware Tools in guest)
govc snapshot.create -vm "$VmName" -quiesce "$SnapName"
Write-Output "Snapshot created for $VmName: $SnapName"