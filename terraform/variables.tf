variable "region" {
  description = "AWS requion for all resources."
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Project name used in resources and tags."
  type        = string
  default     = "quevarx"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "prod"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability Zones for subnets."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "alb_ingress_cidr" {
  description = "CIDR allowed to hit the ALB on 443."
  type        = string
  default     = "0.0.0.0/0"
}

variable "master_password" {
  description = "RDS master password."
  type        = string
  sensitive   = true
}

variable "master_username" {
  description = "RDS master username."
  type        = string
  default     = "quevarx_admin"
}

variable "app_username" {
  description = "Airflow scoped username."
  type        = string
  default     = "airflow_app"
}