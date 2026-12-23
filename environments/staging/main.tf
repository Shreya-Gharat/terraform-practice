terraform {
  required_version = ">= 1.10.0"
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

  backend "s3" {
    bucket       = "tf-practice-state-e804b986"
    key          = "environments/staging/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

locals {
  environment = "staging"
}

resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "app" {
  bucket = "tf-env-${local.environment}-${random_id.suffix.hex}"

  tags = {
    Environment = local.environment
  }
}