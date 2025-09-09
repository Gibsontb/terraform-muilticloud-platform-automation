# ============================================================
# Author: TGibson
# File: QUICKSTART.md
# Repo: multicloud-terraform-platform
# Version: 6.6
# Date: 2025-08-12
# ============================================================

# Quickstart CLI

Use the interactive launcher to pick a provider and run a full flow (bootstrap state → init/plan/apply):

```bash
chmod +x bin/mcp
./bin/mcp
```

You can choose **AWS, Azure, GCP, or OCI**, select **dev/stage/prod**, and then pick **landing-zone** or **lift-and-shift**.
If Terragrunt is installed, you'll be prompted to use the live overlays; otherwise, the tool runs the Terraform root with Makefile targets.


## Windows
Use PowerShell:
```powershell
Set-ExecutionPolicy -Scope CurrentUser Bypass -Force
./bin/mcp.ps1
```
or double-click `bin\mcp.cmd` from Explorer.


### Pre-flight checks
- Verifies Terraform is installed.
- Verifies cloud CLI login for the selected provider (AWS/Azure/GCP/OCI).
- If a check fails, you can stop or continue at your own risk.