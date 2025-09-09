# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/vmware/quiesce.sh
# Version: 1.2
# Date: 2025-08-19
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
VCENTER="${1:?vcenter url}"; USER="${2:?user}"; PASS="${3:?pass}"; VM="${4:?vmname}"; SNAP="${5:-pre-migration}"
export GOVC_URL="$VCENTER" GOVC_USERNAME="$USER" GOVC_PASSWORD="$PASS" GOVC_INSECURE=1
govc snapshot.create -vm "$VM" -quiesce "$SNAP"
echo "Snapshot created for $VM: $SNAP"