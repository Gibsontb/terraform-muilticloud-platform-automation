# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: .github/scripts/list-changed-roots.sh
# Version: 1.4
# Date: 2025-09-07
# ============================================================
#!/usr/bin/env bash
set -euo pipefail
# Detect changed Terraform roots (providers/*/*) in the PR.
# Outputs JSON array to GITHUB_OUTPUT as 'matrix' or prints '[]' if none.
base_ref="${{BASE_REF:-${{GITHUB_BASE_REF:-origin/main}}}}"
head_ref="${{HEAD_REF:-${{GITHUB_HEAD_REF:-HEAD}}}}"

# Get changed files
git fetch --no-tags --depth=1 origin "${base_ref#origin/}" || true
changed=$(git diff --name-only "$base_ref"...$head_ref || git diff --name-only "$base_ref")

# Filter to provider roots
roots=$(echo "$changed" | awk -F/ '/^providers\/[^/]+\/[^/]+\// {print $1"/"$2"/"$3}' | sort -u)

# If none, fallback to touched terragrunt live paths
if [[ -z "$roots" ]]; then
  roots=$(echo "$changed" | awk -F/ '/^terragrunt\/live\/[^/]+\/[^/]+\/[^/]+\// {print "providers/"$3"/"$5}' | sort -u)
fi

# As JSON
arr="["
for r in $roots; do
  if [[ -d "$r" ]]; then
    arr="$arr\"$r\","
  fi
done
arr="${arr%,}]"
echo "matrix=$arr" >> "$GITHUB_OUTPUT"