# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/migration/azcopy.ps1
# Version: 7.4
# Date: 2025-08-29
# ============================================================
param([Parameter(Mandatory=$true)][string]$Src, [Parameter(Mandatory=$true)][string]$Dst)
# Requires: azcopy installed and logged in (azcopy login or SAS URLs)
azcopy copy $Src $Dst --recursive