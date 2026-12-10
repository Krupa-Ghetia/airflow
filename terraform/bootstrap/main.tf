provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = var.project
      ManagedBy = "terraform"
      Component = "tf-bootstrap"
    }
  }
}

# --- S3 bucket: the remote state store ---
resource "aws_s3_bucket" "quevarx_state" {
  bucket = var.state_bucket_name

  lifecycle {
    prevent_destory = true
  }
}

resource "aws_s3_bucket_versioning" "quevarx_state" {
  bucket = aws_s3_bucket.quevarx_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "quevarx_state" {
  bucket = aws_s3_bucket.quevarx_state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "quevarx_state" {
  bucket                  = aws_s3_bucket.quevarx_state.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# --- DynamoDB: the state lock ---
resource "aws_dynamodb_table" "quevarx_lock" {
  name         = var.lock_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  lifecycle {
    prevent_destory = true
  }
}