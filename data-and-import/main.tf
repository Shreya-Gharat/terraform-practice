terraform {
  required_version = ">= 1.10.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "tf-practice-state-e804b986"
    key          = "data-and-import/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

data "aws_caller_identity" "current" {}

data "aws_vpc" "default" {
  default = true
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

resource "aws_security_group" "from_data" {
  name_prefix = "tf-data-demo-"
  description = "Security group in the default VPC, found with a data source"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "tf-data-demo"
  }
}

resource "terraform_data" "provisioner-demo" {
  provisioner "local-exec" {
    command = "echo Provisioner ran on $(date)"
  }
}



resource "aws_s3_bucket" "imported" {
  bucket = "tf-import-demo-12345"

  tags = {
    Owner = "manual"
  }
}























