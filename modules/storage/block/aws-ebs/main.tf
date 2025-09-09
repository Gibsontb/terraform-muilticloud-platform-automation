# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/block/aws-ebs/main.tf
# Version: 5.0
# Date: 2025-09-05
# ============================================================
resource "aws_ebs_volume" "vol" {
  availability_zone = var.az
  size              = var.size_gb
  type              = var.type
  encrypted         = true
  tags = merge({ Name = var.name }, var.labels)
}
output "volume_id" { value = aws_ebs_volume.vol.id }