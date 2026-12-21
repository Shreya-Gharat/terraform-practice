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

  lifecycle {
    ignore_changes = [tags]
  }
}

resource "aws_s3_bucket" "protected" {
  bucket = "${local.name_prefix}-protected-${random_id.suffix.hex}"
  tags   = local.tags

  lifecycle {
    prevent_destroy = false
  }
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

resource "aws_security_group" "web" {
  name_prefix = "${local.name_prefix}-web-"
  description = "Web access managed by Terraform"

  dynamic "ingress" {
    for_each = var.allowed_ports
    content {
      description = "Allow port ${ingress.value}"
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  lifecycle {
    create_before_destroy = true
  }

  tags = local.tags
}