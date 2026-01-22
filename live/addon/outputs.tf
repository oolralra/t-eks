output "aws_load_balancer_controller_role_arn" {
  description = "ARN of IAM role for AWS Load Balancer Controller"
  value       = module.addon.aws_load_balancer_controller_role_arn
}

output "aws_load_balancer_controller_installed" {
  description = "Whether AWS Load Balancer Controller is installed"
  value       = module.addon.aws_load_balancer_controller_installed
}

# Secrets Store CSI Driver
output "secrets_store_csi_driver_installed" {
  description = "Whether Secrets Store CSI Driver is installed"
  value       = module.addon.secrets_store_csi_driver_installed
}

# EFS CSI Driver
output "efs_csi_driver_role_arn" {
  description = "ARN of IAM role for EFS CSI Driver"
  value       = module.addon.efs_csi_driver_role_arn
}

output "efs_csi_driver_installed" {
  description = "Whether EFS CSI Driver is installed"
  value       = module.addon.efs_csi_driver_installed
}

output "efs_file_system_id" {
  description = "EFS File System ID"
  value       = module.addon.efs_file_system_id
}

output "efs_storage_class_name" {
  description = "EFS StorageClass name for dynamic provisioning"
  value       = module.addon.efs_storage_class_name
}

# Secrets Manager Access
output "secrets_manager_role_arn" {
  description = "ARN of IAM role for Secrets Manager access"
  value       = module.addon.secrets_manager_role_arn
}

output "secrets_manager_service_account_name" {
  description = "ServiceAccount name for Secrets Manager access"
  value       = module.addon.secrets_manager_service_account_name
}
