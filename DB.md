# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: DB.md
# Version: 4.0
# Date: 2025-08-25
# ============================================================
# Databases (Baseline)

- **AWS RDS Postgres** → `providers/aws/db-postgres`
- **Azure SQL** → `providers/azure/db-sql`
- **GCP Cloud SQL Postgres** → `providers/gcp/db-postgres`
- **OCI Autonomous Database** → `providers/oci/db-autonomous`

Each stack outputs a connection handle you can wire into apps.