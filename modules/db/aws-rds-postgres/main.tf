# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db/aws-rds-postgres/main.tf
# Version: 2.0
# Date: 2025-09-01
# ============================================================
variable "name"    { type = string }
variable "engine_version" { type = string, default = "15.3" }
variable "instance_class" { type = string, default = "db.t3.medium" }
variable "username" { type = string, default = "pgadmin" }
variable "password" { type = string }
variable "subnet_ids" { type = list(string) }
variable "vpc_security_group_ids" { type = list(string), default = [] }
variable "allocated_storage" { type = number, default = 50 }
variable "labels" { type = map(string), default = {} }

resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-subnets"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "pg" {
  identifier = var.name
  engine = "postgres"
  engine_version = var.engine_version
  instance_class = var.instance_class
  username = var.username
  password = var.password
  db_subnet_group_name = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.vpc_security_group_ids
  allocated_storage = var.allocated_storage
  storage_encrypted = true
  skip_final_snapshot = true
  tags = var.labels
}

output "endpoint" { value = aws_db_instance.pg.address }