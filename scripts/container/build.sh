# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: scripts/container/build.sh
# Version: 5.6
# Date: 2025-09-07
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
usage(){ cat <<USAGE
Build and push a Docker image to a cloud registry.
Usage: scripts/container/build.sh --cloud <aws|azure|gcp|oci> --repo <repo> --tag <tag> [--path .]
USAGE
}
CLOUD=""; REPO=""; TAG=""; PATH_CTX="."
while [[ $# -gt 0 ]]; do case "$1" in
  --cloud) CLOUD="$2"; shift 2;;
  --repo) REPO="$2"; shift 2;;
  --tag) TAG="$2"; shift 2;;
  --path) PATH_CTX="$2"; shift 2;;
  *) usage; exit 2;;
esac; done
[[ -z "$CLOUD" || -z "$REPO" || -z "$TAG" ]] && { usage; exit 2; }
docker build -t "$REPO:$TAG" "$PATH_CTX"
case "$CLOUD" in
  aws) aws ecr get-login-password | docker login --username AWS --password-stdin "$(echo "$REPO" | awk -F/ '{print $1}')" ;;
  azure) az acr login --name "$(echo "$REPO" | awk -F. '{print $1}')" ;;
  gcp) gcloud auth configure-docker --quiet ;;
  oci) echo "Login to OCIR with 'docker login <region>.ocir.io' beforehand.";;
esac
docker push "$REPO:$TAG"