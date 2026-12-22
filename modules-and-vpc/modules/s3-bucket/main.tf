resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "this" {
  bucket = "${var.name_prefix}-${random_id.suffix.hex}"
  tags   = var.tags
}