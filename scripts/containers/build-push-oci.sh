# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/containers/build-push-oci.sh
# Version: 6.4
# Date: 2025-09-03
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
REGION="${1:?region key e.g. iad}"
TENANCY_NS="${2:?tenancy namespace}"
REPO="${3:?repo name e.g. web}"
IMAGE="${4:-web}"
TAG="${5:-latest}"
docker login "${REGION}.ocir.io" -u "${TENANCY_NS}/$(oci iam user get --user-id $(oci iam user list --all --query 'data[0].id' --raw-output))"
docker build -t "${IMAGE}:${TAG}" .
docker tag "${IMAGE}:${TAG}" "${REGION}.ocir.io/${TENANCY_NS}/${REPO}:${TAG}"
docker push "${REGION}.ocir.io/${TENANCY_NS}/${REPO}:${TAG}"
echo "pushed: ${REGION}.ocir.io/${TENANCY_NS}/${REPO}:${TAG}"