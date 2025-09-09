# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: ci/oci-ci.md
# Version: 4.6
# Date: 2025-08-30
# ============================================================
# OCI CI notes (API key fallback)

Use API Key auth in GitHub Actions:
- Secrets: `OCI_TENANCY_OCID`, `OCI_USER_OCID`, `OCI_FINGERPRINT`, `OCI_REGION`, `OCI_PRIVATE_KEY`
- Export in the workflow before running `oci`/`terraform`.