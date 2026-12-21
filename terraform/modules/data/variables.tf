variable "project" {
  description = "Project name, used in resource names (passed from root)."
  type        = string
}

variable "environment" {
  description = "Deployment environment, used in resource names (passed from root)."
  type        = string
}

variable "private_data_subnet_ids" {
  description = "IDs of the private-data subnets (≥2 AZs) the RDS subnet group spans. Passed from module.network.private_data_subnet_ids."
  type        = list(string)
}

variable "postgres_family" {
  description = "RDS parameter-group family (ties the group to a Postgres major version)."
  type        = string
  default     = "postgres16"
}

variable "rds_sg_id" {
  description = "ID of the rds security group (admits 5432 from airflow-sg only). Passed from module.network.rds_sg_id."
  type        = string
}

variable "master_username" {
  description = "Master (admin) username for the RDS instance — owns the airflow metadata DB and creates the scoped airflow_app role via bootstrap."
  type        = string
  default     = "quevarx_admin"
}

variable "master_password" {
  description = "Master password for the RDS instance. Injected at apply-time, never committed. On AWS this comes from Secrets Manager via the secrets module."
  type        = string
  sensitive   = true
}

variable "app_username" {
  description = "Login name for the scoped (non-master) role Airflow connects as. Referenced by bootstrap.sql and the compute module's Airflow connection string."
  type        = string
  default     = "airflow_app"
}