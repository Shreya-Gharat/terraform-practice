terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "random_id" "suffix" {
  byte_length = 3
}

locals {
  name_prefix = lower("${var.project}-${var.environment}")
  tier        = var.environment == "prod" ? "critical" : "standard"
  tags = merge(var.common_tags, {
    Project     = var.project
    Environment = var.environment
    Tier        = local.tier
  })
}

resource "aws_s3_bucket" "scratch" {
  count  = var.scratch_bucket_count
  bucket = "${local.name_prefix}-scratch-${count.index}-${random_id.suffix.hex}"
  tags   = local.tags
}

resource "aws_s3_bucket" "audit" {
  count  = var.environment == "prod" ? 1 : 0
  bucket = "${local.name_prefix}-audit-${random_id.suffix.hex}"
  tags   = local.tags
}

resource "aws_s3_bucket" "named" {
  for_each = var.buckets
  bucket   = "${local.name_prefix}-${each.key}-${random_id.suffix.hex}"

  tags = merge(local.tags, {
    Purpose  = each.value.purpose
    KeepDays = tostring(each.value.keep_days)
  })
}