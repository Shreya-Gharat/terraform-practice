output "logs_bucket_name" {
  value = module.logs_bucket.bucket_name
}

output "assets_bucket_name" {
  value = module.assets_bucket.bucket_name
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "private_subnet_id" {
  value = aws_subnet.private.id
}
