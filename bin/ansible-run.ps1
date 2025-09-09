# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: bin/ansible-run.ps1
# Version: 1.8
# Date: 2025-08-25
# ============================================================
param([Parameter(ValueFromRemainingArguments=$true)][string[]]$Args)
$root = Split-Path -Parent $PSScriptRoot
$adir = Join-Path $root "ansible"
Set-Location $adir
if (Get-Command ansible-playbook -ErrorAction SilentlyContinue) {
  ansible-playbook @Args
} elseif (Get-Command wsl.exe -ErrorAction SilentlyContinue) {
  $path = wsl.exe wslpath -a -u "$adir"
  wsl.exe -e bash -lc "cd $path && ansible-playbook $($Args -join ' ')"
} else {
  Write-Error "ansible-playbook not found. Install Ansible or enable WSL."
  exit 1
}