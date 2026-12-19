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
  byte_length = 4
}

resource "aws_s3_bucket" "practice" {
  bucket = "tf-practice-state-${random_id.suffix.hex}"

  tags = {
    Name      = "tf-practice-bucket"
    ManagedBy = "terraform"
  }
}

resource "aws_instance" "practice" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name      = "tf-practice-ec2"
    ManagedBy = "terraform"
  }
}