output "state_bucket_name" {
  description = "Name of the S3 bucket that stores Terraform state"
  value       = aws_s3_bucket.state.id
}

output "state_kms_key_arn" {
  description = "ARN of the KMS key that encrypts Terraform state"
  value       = aws_kms_key.state.arn
}

output "state_kms_key_alias" {
  description = "Alias of the KMS key that encrypts Terraform state"
  value       = aws_kms_alias.state.name
}
