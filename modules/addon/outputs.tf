output "aws_load_balancer_controller_role_arn" {
  description = "ARN of IAM role for AWS Load Balancer Controller"
  value       = var.enable_aws_load_balancer_controller ? aws_iam_role.aws_load_balancer_controller[0].arn : null
}

output "aws_load_balancer_controller_installed" {
  description = "Whether AWS Load Balancer Controller is installed"
  value       = var.enable_aws_load_balancer_controller
}

# Secrets Store CSI Driver Outputs
output "secrets_store_csi_driver_installed" {
  description = "Whether Secrets Store CSI Driver is installed"
  value       = var.enable_secrets_store_csi_driver
}

# EFS CSI Driver Outputs
output "efs_csi_driver_role_arn" {
  description = "ARN of IAM role for EFS CSI Driver"
  value       = var.enable_efs_csi_driver ? aws_iam_role.efs_csi_driver[0].arn : null
}

output "efs_csi_driver_installed" {
  description = "Whether EFS CSI Driver is installed"
  value       = var.enable_efs_csi_driver
}

output "efs_file_system_id" {
  description = "EFS File System ID"
  value       = var.enable_efs_csi_driver && var.create_efs_file_system ? aws_efs_file_system.main[0].id : null
}

output "efs_storage_class_name" {
  description = "EFS StorageClass name for dynamic provisioning"
  value       = var.enable_efs_csi_driver && var.create_efs_file_system ? "efs-sc" : null
}

# Secrets Manager Access Outputs
output "secrets_manager_role_arn" {
  description = "ARN of IAM role for Secrets Manager access"
  value       = var.enable_secrets_store_csi_driver ? aws_iam_role.secrets_manager_access[0].arn : null
}

output "secrets_manager_service_account_name" {
  description = "ServiceAccount name for Secrets Manager access"
  value       = var.enable_secrets_store_csi_driver ? var.secrets_manager_service_account_name : null
}
