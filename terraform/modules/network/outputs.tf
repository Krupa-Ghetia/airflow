output "vpc_id" {
  description = "The VPC id."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet ids (ALB lives here)."
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "Private-app subnet ids (the Airflow EC2 box)."
  value       = aws_subnet.private_app[*].id
}

output "private_data_subnet_ids" {
  description = "Private-data subnet ids (RDS subnet group)."
  value       = aws_subnet.private_data[*].id
}

output "alb_sg_id" {
  description = "alb-sg id (attach to the ALB)."
  value       = aws_security_group.alb.id
}

output "airflow_sg_id" {
  description = "airflow-sg id (attach to EC2 box)."
  value       = aws_security_group.airflow.id
}

output "rds_sg_id" {
  description = "rds-sg id (attach to RDS instance)."
  value       = aws_security_group.rds.id
}

output "vpce_sg_id" {
  description = "vpce-sg id (already wired to the interface endpoints)."
  value       = aws_security_group.vpce.id
}