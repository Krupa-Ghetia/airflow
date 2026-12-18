output "vpc_id" {
  description = "ID of the VPC."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets (one per AZ)."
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

