# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: policy/terraform/deny_public_ips.rego
# Version: 4.0
# Date: 2025-08-30
# ============================================================
package terraform.deny_public_ips

# This policy expects Terraform plan JSON input; works with 'conftest test -p policy/terraform plan.json'
# It flags public IP attachment/enablement on common resources across AWS/Azure/GCP.

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "aws_instance"
  is_true(r.change.after.associate_public_ip_address)
  msg := sprintf("aws_instance %s must not have public IPs", [r.address])
}

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "aws_lb"
  r.change.after.load_balancer_type == "application"
  is_true(r.change.after.internal) == false
  msg := sprintf("aws_lb %s must be internal", [r.address])
}

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "azurerm_public_ip"
  msg := sprintf("azurerm_public_ip %s is not allowed", [r.address])
}

deny[msg] {
  some r
  r := input.resource_changes[_]
  r.type == "google_compute_address"
  is_true(r.change.after.address_type == "EXTERNAL") or not r.change.after.address_type
  msg := sprintf("google_compute_address %s external IP not allowed", [r.address])
}

is_true(x) {
  x == true
}