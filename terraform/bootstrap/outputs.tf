output "state_bucket_name" {
  description = "S3 bucket: the remote state store."
  value       = aws_s3_bucket.quevarx_state.id
}

output "lock_table_name" {
  description = "DynamoDB: the state lock."
  value       = aws_dynamodb_table.lock.name
}

output "region" {
  value = var.aws_region
}