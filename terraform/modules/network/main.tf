resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.project}-${var.environment}-vpc"
  }
}

resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-igw"
  }
}

resource "aws_subnet" "public" {
  count             = length(var.public_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnet_cidrs[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "${var.project}-{var.environment}-public-${var.azs[count.index]}"
    Tier = "public"
  }
}

resource "aws_subnet" "private_app" {
  count             = length(var.private_app_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_app_subnet_cidrs[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "${var.project}-${var.environment}-private-app-${var.azs[count.index]}"
    Tier = "private-app"
  }
}

resource "aws_subnet" "private_data" {
  count             = length(var.private_data_subnet_cidrs)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_data_subnet_cidrs[count.index]
  availability_zone = var.azs[count.index]

  tags = {
    Name = "${var.project}-${var.environment}-private-data-${var.azs[count.index]}"
    Tier = "private-data"
  }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "${var.project}-${var.environment}-public-rt"
  }
}

resource "aws_route_table_association" "public" {
  count          = length(aws_subnet.public)
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table" "private_app" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-private-app-rt"
  }
}

resource "aws_route_table_association" "private_app" {
  count          = length(aws_subnet.private_app)
  subnet_id      = aws_subnet.private_app.id
  route_table_id = aws_route_table.private_app.id
}

resource "aws_route_table" "private_data" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-private-data-rt"
  }
}

resource "aws_route_table_association" "private_data" {
  count          = length(aws_subnet.private_data)
  subnet_id      = aws_subnet.private_data.id
  route_table_id = aws_route_table.private_data.id
}

resource "aws_security_group" "alb" {
  name        = "${var.project}-${var.environment}-alb-sg"
  description = "Public ALB: HTTPS in from the admin IP, out to the Airflow box."
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-alb-sg"
    Tier = "public"
  }
}

resource "aws_security_group" "airflow" {
  name        = "${var.project}-${var.environment}-airflow-sg"
  description = "Airflow EC2 box: UI in from the ALB, out to RDS and VPC endpoints."
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-airflow-sg"
    Tier = "private"
  }
}

resource "aws_security_group" "rds" {
  name        = "${var.project}-${var.environment}-rds-sg"
  description = "RDS Postgres: 5432 in from airflow box only."
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-rds-sg"
    Tier = "private"
  }
}

resource "aws_security_group" "vpce" {
  name        = "${var.project}-${var.environment}-vpce-sg"
  description = "Interface VPC endpoints: 443 in from airflow box only."
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "${var.project}-${var.environment}-vpce-sg"
    Tier = "private"
  }
}

resource "aws_vpc_security_group_ingress_rule" "alb_https_in" {
  security_group_id = aws_security_group.alb.id
  description       = "HTTPS from external IP."
  cidr_ipv4         = var.alb_ingress_cidr
  from_port         = 443
  to_port           = 443
  ip_protocal       = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-alb-https-in"
  }
}

resource "aws_vpc_security_group_egress_rule" "alb_to_airflow" {
  security_group_id            = aws_security_group.alb.id
  description                  = "Forward to airflow api server on 8080."
  referenced_security_group_id = aws_security_group.airflow.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-alb-to-airflow"
  }
}

resource "aws_vpc_security_group_ingress_rule" "airflow_from_alb" {
  security_group_id            = aws_security_group.airflow.id
  description                  = "UI/API traffic from the ALB."
  referenced_security_group_id = aws_security_group.alb.id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-airflow-from-alb"
  }
}

resource "aws_vpc_security_group_egress_rule" "airflow_to_rds" {
  security_group_id            = aws_security_group.airflow.id
  description                  = "Airflow to RDS."
  referenced_security_group_id = aws_security_group.rds.id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-airflow-to-rds"
  }
}

resource "aws_vpc_security_group_egress_rule" "airflow_to_vpce" {
  security_group_id            = aws_security_group.airflow.id
  description                  = "HTTPS to the interface VPC endpoints (Secrets Manager, ECR, Logs, SSM)."
  referenced_security_group_id = aws_security_group.vpce.id
  from_port                    = 443
  to_port                      = 443
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-airflow-to-vpce"
  }
}

resource "aws_vpc_security_group_egress_rule" "airflow_to_s3" {
  security_group_id = aws_security_group.airflow.id
  description       = "HTTPS to S3 (gateway endpoint) for ECR image layers."
  prefix_list_id    = aws_vpc_endpoint.s3.prefix_list_id
  from_port         = 443
  to_port           = 443
  ip_protocal       = "tcp"

  tags = {
    Name = "${var.project}-{var.environment}-airflow-to-s3"
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_airflow" {
  security_group_id            = aws_security_group.rds.id
  description                  = "RDS from Airflow box only."
  referenced_security_group_id = aws_security_group.airflow.id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-rds-from-airflow"
  }
}

resource "aws_vpc_security_group_ingress_rule" "vpce_from_airflow" {
  security_group_id            = aws_security_group.vpce.id
  description                  = "HTTPS from Airflow box only."
  referenced_security_group_id = aws_security_group.airflow.id
  from_port                    = 443
  to_port                      = 443
  ip_protocal                  = "tcp"

  tags = {
    Name = "${var.project}-${var.environment}-vpce-from-airflow"
  }
}

data "aws_region" "current" {}

resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${data.aws_region.current.region}.s3"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = [aws_route_table.private_app.id]

  tags = {
    Name = "${var.project}-${var.environment}-s3-gw"
  }
}

locals {
  interface_endpoints = [
    "ecr.api",
    "ecr.dkr",
    "secretsmanager",
    "logs",
    "ssm",
    "ssmmessages",
    "ec2messages",
  ]
}

resource "aws_vpc_endpoint" "interface" {
  for_each = toset(local.interface_endpoints)

  vpc_id              = aws_vpc.main.id
  service_name        = "com.amazonaws.${data.aws_region.current.region}.${each.key}"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = aws_subnet.private_app[*].id
  security_group_ids  = [aws_security_group.vpce.id]
  private_dns_enabled = true

  tags = {
    Name = "${var.project}-${var.environment}-${each.key}-vpce"
  }
}