resource "aws_db_subnet_group" "main" {
  name       = "${var.project}-${var.environment}-rds"
  subnet_ids = var.private_data_subnet_ids

  tags = {
    Name = "${var.project}-${var.environment}-rds-subnet-group"
  }
}

resource "aws_db_parameter_group" "main" {
  name   = "${var.project}-${var.environment}-pg16"
  family = var.postgres_family

  tags {
    Name = "${var.project}-${var.environment}-rds-params"
  }
}

resource "aws_db_instance" "main" {
  identifier = "${var.project}-${var.environment}"

  engine         = postgres
  engine_version = "16.10"
  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 100
  storage_type          = gp3
  storage_encrypted     = true

  db_name  = "airflow"
  username = var.master_username
  password = var.master_password
  port     = 5432

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [var.rds_sg_id]
  publicly_accessible    = false

  parameter_group_name = aws_db_parameter_group.main.name

  multi_az = false

  backup_retention_period = 7
  backup_window           = "18:00-18:30"
  maintenance_window      = "Mon:18:30-Mon:19:00"

  skip_final_snapshot = true
  deletion_protection = false

  tags = {
    Name = "${var.project}-${var.environment}-rds"
  }
}