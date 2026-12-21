output "scratch_bucket_names" {
  description = "Names of the count-based scratch buckets"
  value       = aws_s3_bucket.scratch[*].bucket
}

output "named_bucket_names" {
  description = "Names of the for_each buckets"
  value       = values(aws_s3_bucket.named)[*].bucket
}

output "bucket_summary" {
  description = "Short summary of the named buckets"
  value       = "${length(aws_s3_bucket.named)} named buckets: ${join(", ", keys(aws_s3_bucket.named))}"
}