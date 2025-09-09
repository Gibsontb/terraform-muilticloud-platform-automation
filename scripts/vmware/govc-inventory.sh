# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/vmware/govc-inventory.sh
# Version: 9.0
# Date: 2025-08-21
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
VCENTER="${1:?vcenter url}"
USER="${2:?user}"
PASS="${3:?pass}"
export GOVC_URL="$VCENTER"
export GOVC_USERNAME="$USER"
export GOVC_PASSWORD="$PASS"
export GOVC_INSECURE=1
govc find / -type m | while read -r vm; do
  govc vm.info -json "$vm" | jq -r '.VirtualMachines[0].Summary as $s | "\($s.Config.Name),\($s.Guest.GuestFullName),\($s.Config.NumCpu),\($s.Config.MemorySizeMB),\($s.Runtime.PowerState)"'
done