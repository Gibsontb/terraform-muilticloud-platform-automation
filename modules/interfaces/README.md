# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/interfaces/README.md
# Version: 4.0
# Date: 2025-08-22
# ============================================================
# Interfaces (Contracts)

These define inputs/outputs expected across providers, so stacks can swap modules without rewrite.

## network
**Inputs**
- `name` (string): base name
- `cidr_block` or `address_space` (string)
- `subnets` (list<object>)
- `labels` (map(string)) — optional

**Outputs**
- `id` (string)
- `subnet_ids` (map(string)|list(string))

## compute
**Inputs**
- `name` (string)
- `subnet_id` (string)
- `machine` (string) — instance_type/vm_size/machine_type/shape
- `labels` (map(string)) — optional

**Outputs**
- `id` (string)
- `private_ip` (string)

## storage
**Inputs**
- `name` (string)
- `labels` (map(string))

**Outputs**
- `id` (string)
- `name` (string)