variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Project name used in resource names"
  type        = string
  default     = "tf-loops"
}

variable "environment" {
  description = "Environment name: dev, staging or prod"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod", "staging"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "scratch_bucket_count" {
  description = "How many numbered scratch buckets to create"
  type        = number
  default     = 2

  validation {
    condition     = var.scratch_bucket_count >= 0 && var.scratch_bucket_count <= 5
    error_message = "scratch_bucket_count must be between 0 and 5."
  }
}

variable "common_tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default = {
    ManagedBy = "terraform"
  }
}

variable "allowed_ports" {
  description = "Ports opened in the security group"
  type        = list(number)
  default     = [80, 443]
}

variable "buckets" {
  description = "Buckets to create, keyed by a short name"
  type = map(object({
    purpose   = string
    keep_days = number
  }))
}