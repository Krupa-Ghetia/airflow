variable "project" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "private_data_subnet_ids" {
  description = "IDs of the private-data subnets the RDS subnet group spans."
  type        = list(string)
}

variable "postgres_family" {
  description = "RDS parameter-group family (ties the group to a Postgres major version)."
  type        = string
  default     = "postgres16"
}

variable "rds_sg_id" {
  description = "ID of the rds security group (admits 5432 from airflow-sg only)."
  type        = string
}

variable "master_username" {
  description = "Master username for the RDS instance."
  type        = string
  default     = "quevarx_admin"
}

variable "master_password" {
  description = "Master password for the RDS instance."
  type        = string
  sensitive   = true
}

variable "app_username" {
  description = "Airflow username for the RDS instance."
  type        = string
  default     = "airflow_app"
}