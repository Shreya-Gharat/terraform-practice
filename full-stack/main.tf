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
    key          = "full-stack/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region
}

locals {
  tags = {
    Project   = var.project
    ManagedBy = "terraform"
  }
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

module "network" {
  source   = "./modules/network"
  name     = var.project
  region   = var.region
  vpc_cidr = "10.0.0.0/16"
  tags     = local.tags
}

module "web" {
  source             = "./modules/web"
  name               = var.project
  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
  ami_id             = data.aws_ami.al2023.id
  instance_count     = 2
  tags               = local.tags
}
