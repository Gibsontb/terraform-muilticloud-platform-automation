# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/migration/aws-datasync.sh
# Version: 7.2
# Date: 2025-08-30
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
echo "This helper shows how to create a DataSync task via CLI."
echo "Docs: https://docs.aws.amazon.com/datasync/latest/userguide/what-is-datasync.html"
echo "Usage: scripts/migration/aws-datasync.sh <source-uri> <dest-uri> <region>"
SRC="${1:-}"; DST="${2:-}"; REGION="${3:-us-east-1}"
[[ -z "$SRC" || -z "$DST" ]] && { echo "Missing source or destination"; exit 2; }
# Create locations
SRC_ARN=$(aws datasync create-location-s3 --s3-bucket-arn "$SRC" --region "$REGION" --s3-config BucketAccessRoleArn="" --query LocationArn --output text || true)
DST_ARN=$(aws datasync create-location-s3 --s3-bucket-arn "$DST" --region "$REGION" --s3-config BucketAccessRoleArn="" --query LocationArn --output text || true)
# Create task
TASK_ARN=$(aws datasync create-task --source-location-arn "$SRC_ARN" --destination-location-arn "$DST_ARN" --region "$REGION" --query TaskArn --output text)
echo "Task: $TASK_ARN"
aws datasync start-task-execution --task-arn "$TASK_ARN" --region "$REGION"