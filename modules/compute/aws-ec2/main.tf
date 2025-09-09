# ============================================================
# Author: TGibson
# File: modules/compute/aws-ec2/main.tf
# Repo: multicloud-terraform-platform
# Version: 7.8
# Date: 2025-08-14
# ============================================================

data "aws_ami" "selected" {
 most_recent = true
 owners = ["amazon"]
 filter {
 name = "name"
 values = [var.ami_filter_name]
 }
}

resource "aws_instance" "vm" {
 ami = data.aws_ami.selected.id
 instance_type = var.instance_type
 subnet_id = var.subnet_id
 key_name = var.key_name
 vpc_security_group_ids = var.security_group_ids
 root_block_device {
 volume_size = var.root_volume_size
 }
 tags = { Name = var.name }
  tags = merge({ Name = var.name }, var.labels)
}

output "instance_id" { value = aws_instance.vm.id }
output "private_ip" { value = aws_instance.vm.private_ip }