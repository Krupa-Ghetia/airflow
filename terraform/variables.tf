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
  description = "Availability Zones for subnets. Two minimum — RDS subnet groups require >= 2 AZs."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "alb_ingress_cidr" {
  description = "CIDR allowed to hit the ALB on 443. Your-IP/32 for a locked-down box, 0.0.0.0/0 for open."
  type        = string
  default     = "0.0.0.0/0"
}