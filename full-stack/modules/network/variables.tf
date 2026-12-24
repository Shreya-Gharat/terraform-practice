variable "name" {
  description = "Name prefix for network resources"
  type        = string
}

variable "region" {
  description = "AWS region, used to pick two availability zones"
  type        = string
}

variable "vpc_cidr" {
  description = "IP range of the VPC"
  type        = string
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}