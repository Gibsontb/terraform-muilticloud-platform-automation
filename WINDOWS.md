
# ============================================================
# Author: TGibson
# File: WINDOWS.md
# Repo: multicloud-terraform-platform
# Version: 7.8
# Date: 2025-09-05
# ============================================================

# Windows usage

## Option A — PowerShell (recommended)
1. Install Terraform (and optionally Terragrunt) and your cloud CLIs (AWS CLI / Azure CLI / gcloud / OCI CLI).
2. Open **PowerShell** and run:
   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser Bypass -Force
   ./bin/mcp.ps1
   ```
3. Follow the prompts to select **provider → environment → stack**, optionally bootstrap state, and apply.

Run non-interactively:
```powershell
./bin/mcp.ps1 -Provider aws -Env dev -Stack landing-zone -UseTerragrunt
```

## Option B — WSL or Git Bash
- Use the Bash launcher: `./bin/mcp` (same flow).

## Notes
- Ensure your cloud CLI is authenticated before running.
- If your org blocks script execution, run PowerShell as admin and set execution policy for the current user as shown above.


### Pre-flight checks
- Verifies Terraform is installed.
- Verifies cloud CLI login for the selected provider (AWS/Azure/GCP/OCI).
- If a check fails, you can stop or continue at your own risk.