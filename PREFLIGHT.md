\# ============================================================

\# Author: TGibson

\# Repo: multicloud-terraform-platform

\# File: PREFLIGHT.md

\# Version: 6.0

\# Date: 2025-08-15

\# ============================================================



\# Preflight checks



The orchestrator now performs preflight validation **before** provisioning:

* **Authentication** sanity for the chosen cloud (CLI calls).
* **CIDR** validation: subnets must be inside the VPC/VNet and not overlap each other.
* **Basic quotas**: quick headroom checks (vCPUs/CPUS/VPC count) with cloud CLIs when available.

Warnings are shown and you can correct inputs on the spot.



