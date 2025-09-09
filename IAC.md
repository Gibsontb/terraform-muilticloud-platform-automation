# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: IAC.md
# Version: 4.2
# Date: 2025-08-24
# ============================================================
# IaC Library (Stage 3)

## Standards
- `modules/standards/naming`: builds consistent names like `org-env-app-component[-region]`.
- `modules/standards/tags`: merges org/env/app/owner with extra labels; maps to tags/labels/freeform_tags per cloud.

## Interfaces
Contracts live in `modules/interfaces/README.md`. Provider modules align to these inputs/outputs.

## Using standards in a stack
```hcl
module "naming" {
  source        = "../../modules/standards/naming"
  org           = var.org
  env           = var.env
  app           = var.app
  component     = "vpc"
  region_suffix = var.region
}

module "tags" {
  source = "../../modules/standards/tags"
  org    = var.org
  env    = var.env
  app    = var.app
  owner  = "platform"
  extra  = { workload = var.app }
}

module "vpc" {
  source     = "../../modules/network/aws-vpc"
  name       = module.naming.resource_name
  cidr_block = var.cidr_block
  az_count   = 2
  labels     = module.tags.tags
}
```

## Validate modules
```
make validate-modules
```