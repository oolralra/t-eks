output "aws_load_balancer_controller_role_arn" {
  description = "ARN of IAM role for AWS Load Balancer Controller"
  value       = module.addon.aws_load_balancer_controller_role_arn
}

output "aws_load_balancer_controller_installed" {
  description = "Whether AWS Load Balancer Controller is installed"
  value       = module.addon.aws_load_balancer_controller_installed
}
