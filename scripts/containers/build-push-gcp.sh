# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/containers/build-push-gcp.sh
# Version: 6.2
# Date: 2025-09-04
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
PROJECT="${1:?project}"
REGION="${2:-us}"
REPO="${3:?repo id}"
IMAGE="${4:-web}"
TAG="${5:-latest}"
gcloud auth configure-docker "${REGION}-docker.pkg.dev" --quiet
docker build -t "${REGION}-docker.pkg.dev/${PROJECT}/${REPO}/${IMAGE}:${TAG}" .
docker push "${REGION}-docker.pkg.dev/${PROJECT}/${REPO}/${IMAGE}:${TAG}"
echo "pushed: ${REGION}-docker.pkg.dev/${PROJECT}/${REPO}/${IMAGE}:${TAG}"