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
}

provider "aws" {
  region = "ap-south-1"
}

resource "random_id" "suffix" {
  byte_length = 3
}

resource "aws_s3_bucket" "demo" {
  bucket = "tf-state-demo-${terraform.workspace}-${random_id.suffix.hex}"

  tags = {
    Environment = terraform.workspace
    ManagedBy   = "terraform"
  }
}
