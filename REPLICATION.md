# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: REPLICATION.md
# Version: 7.0
# Date: 2025-09-09
# ============================================================
# Replication

- **AWS S3 CRR**: `modules/replication/aws-s3-crr` + `providers/aws/replication-object`
- **Azure Blob ORP**: `modules/replication/azure-blob-orp` + stack
- **GCP Storage Transfer**: scheduled bucket-to-bucket copy (`providers/gcp/replication-transfer`)
- **OCI Object Replication**: region-to-region policy (`providers/oci/replication-object`)