locals {
  prefix = "${var.project_name}-${var.environment}"

  security_groups = {
    vpclink  = "API Gateway VPC Link ENIs"
    backend  = "ECS Backend NestJS container on port 3000"
    postgres = "ECS PostgreSQL container on port 5432"
    efs      = "EFS mount targets on port 2049"
  }
}

resource "aws_security_group" "this" {
  for_each = local.security_groups

  name                   = "${local.prefix}-${each.key}-sg"
  description            = each.value
  vpc_id                 = var.vpc_id
  revoke_rules_on_delete = true

  tags = {
    Name = "${local.prefix}-${each.key}-sg"
  }

  lifecycle {
    create_before_destroy = true
  }
}

# Standard outbound internet/VPC access for ECR pulls, CloudWatch logs, and internal routing
resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  for_each = aws_security_group.this

  security_group_id = each.value.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}

# Backend (:3000) <- VPC Link only
resource "aws_vpc_security_group_ingress_rule" "backend_from_vpclink" {
  security_group_id            = aws_security_group.this["backend"].id
  referenced_security_group_id = aws_security_group.this["vpclink"].id
  ip_protocol                  = "tcp"
  from_port                    = 3000
  to_port                      = 3000
}

# Postgres (:5432) <- Backend only
resource "aws_vpc_security_group_ingress_rule" "postgres_from_backend" {
  security_group_id            = aws_security_group.this["postgres"].id
  referenced_security_group_id = aws_security_group.this["backend"].id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
}

# EFS (:2049) <- Postgres only
resource "aws_vpc_security_group_ingress_rule" "efs_from_postgres" {
  security_group_id            = aws_security_group.this["efs"].id
  referenced_security_group_id = aws_security_group.this["postgres"].id
  ip_protocol                  = "tcp"
  from_port                    = 2049
  to_port                      = 2049
}
