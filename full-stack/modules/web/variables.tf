variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "public_subnet_ids" {
  description = "Subnets for the load balancer"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Subnets for the web servers"
  type        = list(string)
}

variable "ami_id" {
  description = "AMI ID for the web servers"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "How many web servers to run"
  type        = number
  default     = 2
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default     = {}
}