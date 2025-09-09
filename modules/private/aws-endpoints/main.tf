# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/private/aws-endpoints/main.tf
# Version: 7.6
# Date: 2025-09-03
# ============================================================
variable "vpc_id"       { type = string }
variable "subnet_ids"   { type = list(string) }
variable "enable_gateway" { type = bool, default = true } # S3/DynamoDB
variable "services" { type = list(string), default = ["ecr.api","ecr.dkr","ssm","ssmmessages","ec2messages","logs","monitoring","sts"] }
variable "labels"   { type = map(string), default = {} }

resource "aws_security_group" "vpce" {
  name   = "vpce-sg"
  vpc_id = var.vpc_id
  ingress { protocol = "tcp" from_port = 443 to_port = 443 cidr_blocks = ["0.0.0.0/0"] }
  egress  { protocol = "-1" from_port = 0 to_port = 0 cidr_blocks = ["0.0.0.0/0"] }
  tags = var.labels
}

locals {
  svc_map = {
    "ecr.api"     = "com.amazonaws.${data.aws_region.current.name}.ecr.api"
    "ecr.dkr"     = "com.amazonaws.${data.aws_region.current.name}.ecr.dkr"
    "ssm"         = "com.amazonaws.${data.aws_region.current.name}.ssm"
    "ssmmessages" = "com.amazonaws.${data.aws_region.current.name}.ssmmessages"
    "ec2messages" = "com.amazonaws.${data.aws_region.current.name}.ec2messages"
    "logs"        = "com.amazonaws.${data.aws_region.current.name}.logs"
    "monitoring"  = "com.amazonaws.${data.aws_region.current.name}.monitoring"
    "sts"         = "com.amazonaws.${data.aws_region.current.name}.sts"
  }
}

data "aws_region" "current" {}
data "aws_vpc" "vpc" { id = var.vpc_id }

resource "aws_vpc_endpoint" "gateway" {
  count             = var.enable_gateway ? 2 : 0
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.${data.aws_region.current.name}.${element(["s3","dynamodb"], count.index)}"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = data.aws_vpc.vpc.main_route_table_id != "" ? [data.aws_vpc.vpc.main_route_table_id] : []
  tags              = var.labels
}

resource "aws_vpc_endpoint" "iface" {
  for_each          = toset(var.services)
  vpc_id            = var.vpc_id
  service_name      = local.svc_map[each.value]
  vpc_endpoint_type = "Interface"
  subnet_ids        = var.subnet_ids
  security_group_ids= [aws_security_group.vpce.id]
  private_dns_enabled = true
  tags              = var.labels
}

output "interface_endpoint_ids" { value = { for k,v in aws_vpc_endpoint.iface : k => v.id } }
output "gateway_endpoint_ids"   { value = [for g in aws_vpc_endpoint.gateway : g.id] }