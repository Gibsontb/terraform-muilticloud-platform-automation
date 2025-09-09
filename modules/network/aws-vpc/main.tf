# # ============================================================
# Author: TGibson
# Repo: multicloud-terraform-platform
# File: modules/network/aws-vpc/main.tf
# Version: 5.8
# Date: 2025-08-13
# ============================================================
locals {
  name = var.name
}

data "aws_availability_zones" "available" {}

resource "aws_vpc" "vpc" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = merge({ Name = "${local.name}-vpc" }, var.labels)
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id
  tags   = merge({ Name = "${local.name}-igw" }, var.labels)
}

resource "aws_subnet" "edge" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.subnet_edge
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true
  tags = merge({ Name = "${local.name}-edge" }, var.labels)
}

resource "aws_subnet" "app" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = var.subnet_app
  availability_zone = data.aws_availability_zones.available.names[1]
  tags = merge({ Name = "${local.name}-app" }, var.labels)
}

resource "aws_eip" "nat" {
  domain = "vpc"
  tags = merge({ Name = "${local.name}-nat-eip" }, var.labels)
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.edge.id
  tags          = merge({ Name = "${local.name}-nat" }, var.labels)
  depends_on    = [aws_internet_gateway.igw]
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = merge({ Name = "${local.name}-public-rt" }, var.labels)
}

resource "aws_route_table_association" "edge" {
  subnet_id      = aws_subnet.edge.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
  tags = merge({ Name = "${local.name}-private-rt" }, var.labels)
}

resource "aws_route_table_association" "app" {
  subnet_id      = aws_subnet.app.id
  route_table_id = aws_route_table.private.id
}

# Flow logs (optional)
resource "aws_flow_log" "vpc" {
  count                = var.enable_flow_logs ? 1 : 0
  iam_role_arn         = null
  log_destination      = var.flow_logs_destination_arn
  traffic_type         = "ALL"
  log_destination_type = "cloud-watch-logs"
  vpc_id               = aws_vpc.vpc.id
  tags                 = merge({ Name = "${local.name}-flowlogs" }, var.labels)
}

output "vpc_id"           { value = aws_vpc.vpc.id }
output "subnet_edge_id"   { value = aws_subnet.edge.id }
output "subnet_app_id"    { value = aws_subnet.app.id }
output "public_rt_id"     { value = aws_route_table.public.id }
output "private_rt_id"    { value = aws_route_table.private.id }