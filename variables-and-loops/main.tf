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