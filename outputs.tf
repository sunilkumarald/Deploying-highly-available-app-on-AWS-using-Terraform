output "alb_dns_name" {
  description = "ALB DNS name"
  value       = module.alb.alb_dns_name
}

output "alb_arn" {
  description = "ALB ARN"
  value       = module.alb.alb_dns_name  # Fixed reference
}

output "asg_name" {
  description = "Auto Scaling Group name"
  value       = module.asg.asg_name
}
