# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/vmware/govc-inventory.ps1
# Version: 8.8
# Date: 2025-08-22
# ============================================================
param(
  [Parameter(Mandatory=$true)][string]$VCenter,
  [Parameter(Mandatory=$true)][string]$User,
  [Parameter(Mandatory=$true)][string]$Password
)
# Requires govc installed: https://github.com/vmware/govmomi
$env:GOVC_URL = $VCenter
$env:GOVC_USERNAME = $User
$env:GOVC_PASSWORD = $Password
$env:GOVC_INSECURE = "1"
govc find / -type m | ForEach-Object {
  $vm = govc vm.info -json $_ | ConvertFrom-Json
  $summary = $vm.VirtualMachines[0].Summary
  Write-Output ("{0},{1},{2},{3},{4}" -f $summary.Config.Name, $summary.Guest.GuestFullName, $summary.Config.NumCpu, $summary.Config.MemorySizeMB, $summary.Runtime.PowerState)
}