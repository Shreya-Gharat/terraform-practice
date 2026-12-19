output "bucket_name" {
  description = "Name of the s3 bucket"
  value       = aws_s3_bucket.practice.bucket
}

output "bucket_arn" {
  description = "ARN of s3 bucket"
  value       = aws_s3_bucket.practice.arn
}

output "account_id" {
  description = "AWS account this was created in"
  value       = data.aws_caller_identity.current.account_id
}


