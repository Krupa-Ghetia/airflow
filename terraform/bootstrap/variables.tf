variable "aws_region" {
  description = "Region for the state bucket + lock table."
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Project name used as tag."
  type        = string
  default     = "quevarx"
}

variable "state_bucket_name" {
  description = "S3 bucket name for terraform state."
  type        = string
}

variable "lock_table_name" {
  description = "DynamoDB table name for state locking."
  type        = string
  default     = "quevarx-tf-lock"
}

