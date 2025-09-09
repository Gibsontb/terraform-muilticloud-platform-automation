# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: PRIVATE.md
# Version: 6.2
# Date: 2025-08-14
# ============================================================
# Private Access

## AWS VPC Endpoints
- Interface: ECR (api/dkr), SSM, EC2 Messages, Logs, Monitoring, STS
- Gateway: S3, DynamoDB
Stack: `providers/aws/private-endpoints`  
Inputs: `region`, `vpc_id`, `subnet_ids`, `services`, `enable_gateway`

## Azure Private Endpoints
- Attach to Storage/Key Vault/ACR/etc.  
Stack: `providers/azure/private-endpoints`

## GCP Private Service Connect
- Consumer forwarding rule to a **target service** (Google or producer)  
Stack: `providers/gcp/private-psc`

## OCI Service Gateway
- Private access to Oracle Services Network (e.g., Object Storage)  
Stack: `providers/oci/private-service-gateway`