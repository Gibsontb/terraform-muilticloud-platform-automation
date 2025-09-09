# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/db-migration/aws-dms/main.tf
# Version: 2.8
# Date: 2025-08-28
# ============================================================

variable "replication_instance_class" { type = string, default = "dms.t3.medium" }
variable "replication_instance_allocated_storage" { type = number, default = 50 }
variable "vpc_security_group_ids" { type = list(string), default = [] }
variable "replication_subnet_group_id" { type = string }
variable "source_engine" { type = string }   # e.g. mysql|postgres|oracle|sqlserver
variable "target_engine" { type = string }   # e.g. s3|postgres|mysql|...

variable "source_endpoint" { type = map(string) } # { server_name, port, username, password, database_name }
variable "target_endpoint" { type = map(string) }

resource "aws_dms_replication_instance" "inst" {
  replication_instance_class = var.replication_instance_class
  allocated_storage          = var.replication_instance_allocated_storage
  publicly_accessible        = false
  vpc_security_group_ids     = var.vpc_security_group_ids
  replication_subnet_group_id= var.replication_subnet_group_id
}

resource "aws_dms_endpoint" "src" {
  endpoint_id   = "src"
  endpoint_type = "source"
  engine_name   = var.source_engine
  username      = var.source_endpoint["username"]
  password      = var.source_endpoint["password"]
  server_name   = var.source_endpoint["server_name"]
  port          = tonumber(var.source_endpoint["port"])
  database_name = var.source_endpoint["database_name"]
}

resource "aws_dms_endpoint" "dst" {
  endpoint_id   = "dst"
  endpoint_type = "target"
  engine_name   = var.target_engine
  username      = var.target_endpoint["username"]
  password      = var.target_endpoint["password"]
  server_name   = var.target_endpoint["server_name"]
  port          = tonumber(var.target_endpoint["port"])
  database_name = var.target_endpoint["database_name"]
}

resource "aws_dms_replication_task" "task" {
  replication_task_id      = "migration"
  migration_type           = "full-load"
  replication_instance_arn = aws_dms_replication_instance.inst.replication_instance_arn
  source_endpoint_arn      = aws_dms_endpoint.src.endpoint_arn
  target_endpoint_arn      = aws_dms_endpoint.dst.endpoint_arn
  table_mappings           = jsonencode({ rules: [] })
}
output "replication_instance_arn" { value = aws_dms_replication_instance.inst.replication_instance_arn }