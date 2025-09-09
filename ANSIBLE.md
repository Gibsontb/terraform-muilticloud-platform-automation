# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ANSIBLE.md
# Version: 3.2
# Date: 2025-08-29
# ============================================================
# Ansible integration

Use Ansible for pre/post migration actions (quiesce apps, stop services, DNS tweaks, agent installs).

## Layout
- `ansible/ansible.cfg` — defaults
- `ansible/inventory/hosts.ini.template` — copy to `hosts.ini` and fill your targets
- `ansible/pre_migrate.yml` — stops services if downtime is allowed, basic checks
- `ansible/post_migrate.yml` — DNS updates, cloud-init install, Windows DNS flush
- `ansible/roles/linux_common`, `ansible/roles/windows_common` — baseline tasks

## Run
Windows:
```powershell
./bin/ansible-run.ps1 -i ansible/inventory/hosts.ini ansible/pre_migrate.yml --extra-vars "provider=aws downtime=true"
```
Linux/macOS:
```bash
bin/ansible-run -i ansible/inventory/hosts.ini ansible/post_migrate.yml --extra-vars 'dns=["10.0.0.2","10.0.0.3"]'
```

The orchestrator’s migration flow can call these for you when prompted.