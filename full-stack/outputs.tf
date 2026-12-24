output "app_url" {
  description = "URL of the application"
  value       = "http://${module.web.alb_dns_name}"
}

output "target_group_arn" {
  description = "ARN of the target group"
  value       = module.web.target_group_arn
}
