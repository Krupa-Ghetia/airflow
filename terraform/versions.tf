terraform {
  required_version = ">=1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "quevarx-tf-state"
    key            = "global/network/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "quevarx-tf-lock"
    encrypt        = true
  }
}