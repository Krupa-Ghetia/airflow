output "db_endpoint" {
  description = "RDS connection endpoint in host:port form (e.g. for building a DB URL)."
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

output "master_username" {
  description = "RDS master username — used by the bootstrap to create the app role."
  value       = aws_db_instance.main.username
}

output "app_username" {
  description = "Scoped app-role login name — for compute's bootstrap call + Airflow connection string."
  value       = var.app_username
}

output "db_instance_arn" {
  description = "ARN of the RDS instance (for IAM policy scoping in the secrets module)."
  value       = aws_db_instance.main.arn
}