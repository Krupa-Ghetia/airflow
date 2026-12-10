terraform {
  required_version = ">=1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0"
    }
  }
  # No `backend` block here on purpose: bootstrap uses LOCAL state.
}