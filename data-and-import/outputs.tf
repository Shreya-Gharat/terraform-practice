output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "default_vpc_id" {
  value = data.aws_vpc.default.id
}

output "default_vpc_cidr" {
  value = data.aws_vpc.default.cidr_block
}

output "latest_ami_id" {
  value = data.aws_ami.al2023.id
}