# ============================================================
# Author: TGibson
# File: terragrunt/README.md
# Repo: multicloud-terraform-platform
# Version: 1.4
# Date: 2025-08-18
# ============================================================

# Terragrunt live overlays

Use these to keep state/config per environment and call into the provider roots.

templates:
```bash
cd terragrunt/live/aws/dev/landing-zone
terragrunt init
terragrunt apply -auto-approve
```