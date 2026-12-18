variable "project" {
  description = "Project name used in resource Name tags."
  type        = string
}

variable "environment" {
  description = "Deploy environment used in Name tags."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "Availability Zones to spread subnets across."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs, one per AZ (ALB lives here)."
  type        = string
  default     = ["10.0.0.0/24", "10.0.1.0/24"]
}

variable "private_app_subnet_cidrs" {
  description = "Private-app subnet CIDRs, one per AZ (the Airflow EC2 box)."
  type        = string
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "private_data_subnet_cidrs" {
  description = "Private-data subnet CIDRs, one per AZ (RDS)."
  type        = string
  default     = ["10.0.20.0/24", "10.0.21.0/24"]
}

variable "alb_ingress_cidr" {
  description = "CIDR allowed to reach the ALB on 443."
  type        = string
}