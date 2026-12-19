output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.practice.id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.practice.public_ip
}

output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.practice.bucket
}
