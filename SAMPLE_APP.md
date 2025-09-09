# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: SAMPLE_APP.md
# Version: 7.4
# Date: 2025-09-07
# ============================================================
# Sample app for container clusters

A tiny Helm chart is included at `charts/sample-app`. After creating the cluster, you can deploy it:

Linux/macOS:
```
bin/deploy-sample-app
```

Windows (PowerShell):
```
./bin/deploy-sample-app.ps1
```

This installs an nginx Deployment and a LoadBalancer Service in the `sample` namespace and prints the service details.