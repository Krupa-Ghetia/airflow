output "vpc_id" {
  description = "ID of the VPC."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = module.network.public_subnet_ids
}

output "private_app_subnet_ids" {
  description = "IDs of the private-app subnets (the Airflow EC2 box)."
  value       = module.network.private_app_subnet_ids
}

output "private_data_subnet_ids" {
  description = "IDs of the private-data subnets (RDS)."
  value       = module.network.private_data_subnet_ids
}

output "alb_sg_id" {
  description = "Security group ID for the ALB."
  value       = module.network.alb_sg_id
}

output "airflow_sg_id" {
  description = "Security group ID for the Airflow EC2 instance."
  value       = module.network.airflow_sg_id
}

output "rds_sg_id" {
  description = "Security group ID for RDS."
  value       = module.network.rds_sg_id
}

output "vpce_sg_id" {
  description = "Security group ID for the VPC interface endpoints."
  value       = module.network.vpce_sg_id
}

output "db_endpoint" {
  description = "RDS connection endpoint in host:port format."
  value       = aws_db_instance.main.endpoint
}

output "db_address" {
  description = "RDS hostname only (no port) — the DNS name of the instance."
  value       = aws_db_instance.main.address
}

output "db_port" {
  description = "RDS port (5432)."
  value       = aws_db_instance.main.port
}

output "db_name" {
  description = "The initial (metadata) database name — airflow."
  value       = aws_db_instance.main.db_name
}

output "app_username" {
  description = "RDS airflow username."
  value       = var.app_username
}

output "db_instance_arn" {
  description = "ARN of the RDS instance."
  value       = aws_db_instance.main.arn
}

output "secrets_access_role_name" {
  description = "EC2 IAM role name — compute attaches it as the instance profile's role."
  value       = module.secrets.secrets_access_role_name
}

output "secrets_access_role_arn" {
  description = "EC2 IAM role ARN."
  value       = module.secrets.secrets_access_role_arn
}