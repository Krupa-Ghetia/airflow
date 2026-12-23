variable "secrets_access_role_name" {
  description = "Name of the EC2 IAM role; compute attaches it as the instance profile's role."
  value       = aws_iam_role.ec2_secrets.name
}

variable "secrets_access_role_arn" {
  description = "ARN of the EC2 IAM role."
  value       = aws_iam_role.ec2_secrets.arn
}

variable "secrets_access_policy_arn" {
  description = "ARN of the secrets-read policy."
  value       = aws_iam_policy.secrets_read.arn
}