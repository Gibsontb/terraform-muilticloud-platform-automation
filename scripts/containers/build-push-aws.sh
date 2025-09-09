# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/containers/build-push-aws.sh
# Version: 5.8
# Date: 2025-09-06
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?image name e.g. web}"
TAG="${2:-latest}"
REGION="${3:-us-east-1}"
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
REPO="${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com/${IMAGE}"
aws ecr describe-repositories --repository-names "${IMAGE}" --region "${REGION}" >/dev/null 2>&1 || aws ecr create-repository --repository-name "${IMAGE}" --region "${REGION}" >/dev/null
aws ecr get-login-password --region "${REGION}" | docker login --username AWS --password-stdin "${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"
docker build -t "${IMAGE}:${TAG}" .
docker tag "${IMAGE}:${TAG}" "${REPO}:${TAG}"
docker push "${REPO}:${TAG}"
echo "pushed: ${REPO}:${TAG}"