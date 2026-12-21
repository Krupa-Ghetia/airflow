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