# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: policy/terraform/required_tags.rego
# Version: 4.6
# Date: 2025-08-27
# ============================================================
package terraform.required_tags

required = {"owner","env","cost_center"}

deny[msg] {
  input.resource_type
  not has_tags(input)
  msg := sprintf("resource %s missing required tags", [input.address])
}

has_tags(input) {
  some k
  k := required[_]
  input.tags[k]
}