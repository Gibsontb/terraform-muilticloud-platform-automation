# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: MIGRATE_VMWARE.md
# Version: 4.6
# Date: 2025-08-22
# ============================================================
# VMware-aware migration

If your source is **VMware**, you can:
- inventory VMs via `scripts/vmware/govc-inventory.(ps1|sh)` (requires `govc` env vars).
- use the Ansible pre-migration playbook to quiesce services and prep OS.
- proceed with the orchestrator pipeline to provision target cloud and storage.
- use data copy helpers (DataSync/azcopy/gsutil/OCI OS), then cut over.

To get a quick VM list:
```powershell
./scripts/vmware/govc-inventory.ps1 -VCenter https://vcenter.local/sdk -User admin@vsphere.local -Password '...'
```


## Quiesced snapshots
Use `scripts/vmware/quiesce.(ps1|sh)` to create a **quiesced** snapshot before data replication/cutover.