variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.20.0.0/16"
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for EFS mount targets"
  type        = list(string)
  default     = []
}

variable "oidc_provider_arn" {
  description = "OIDC provider ARN for EKS"
  type        = string
}

variable "enable_aws_load_balancer_controller" {
  description = "Enable AWS Load Balancer Controller"
  type        = bool
  default     = true
}

variable "aws_load_balancer_controller_version" {
  description = "AWS Load Balancer Controller Helm chart version"
  type        = string
  default     = "1.6.2"
}

# Secrets Store CSI Driver Variables
variable "enable_secrets_store_csi_driver" {
  description = "Enable Secrets Store CSI Driver"
  type        = bool
  default     = false
}

variable "secrets_store_csi_driver_version" {
  description = "Secrets Store CSI Driver Helm chart version"
  type        = string
  default     = "1.4.0"
}

variable "secrets_store_csi_driver_provider_aws_version" {
  description = "AWS Secrets Manager Provider for Secrets Store CSI Driver version"
  type        = string
  default     = "0.3.6"
}

# EFS CSI Driver Variables
variable "enable_efs_csi_driver" {
  description = "Enable EFS CSI Driver"
  type        = bool
  default     = false
}

variable "efs_csi_driver_version" {
  description = "EFS CSI Driver Helm chart version"
  type        = string
  default     = "3.0.3"
}

variable "create_efs_file_system" {
  description = "Create EFS file system for dynamic provisioning"
  type        = bool
  default     = true
}

# Secrets Manager Access Variables
variable "secrets_manager_secret_arns" {
  description = "List of Secrets Manager secret ARNs to allow access"
  type        = list(string)
  default     = ["arn:aws:secretsmanager:*:*:secret:*"]
}

variable "secrets_manager_service_account_name" {
  description = "ServiceAccount name for Secrets Manager access"
  type        = string
  default     = "test-app-sa"
}

variable "secrets_manager_service_account_namespace" {
  description = "Namespace for Secrets Manager ServiceAccount"
  type        = string
  default     = "default"
}
