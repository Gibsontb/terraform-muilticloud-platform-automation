# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/storage/file/aws-efs/main.tf
# Version: 6.6
# Date: 2025-08-28
# ============================================================
resource "aws_security_group" "nfs" {
  name        = "${var.name}-efs-sg"
  description = "Allow NFS"
  vpc_id      = var.vpc_id
  ingress { from_port = 2049 to_port = 2049 protocol = "tcp" cidr_blocks = var.allowed_cidrs }
  egress  { from_port = 0 to_port = 0 protocol = "-1" cidr_blocks = ["0.0.0.0/0"] }
  tags = var.labels
}

resource "aws_efs_file_system" "fs" {
  creation_token = var.name
  encrypted = true
  tags = merge({ Name = var.name }, var.labels)
}

resource "aws_efs_mount_target" "mt" {
  count           = length(var.subnet_ids)
  file_system_id  = aws_efs_file_system.fs.id
  subnet_id       = var.subnet_ids[count.index]
  security_groups = [aws_security_group.nfs.id]
}

output "file_system_id" { value = aws_efs_file_system.fs.id }