variable "aws_region" {
  description = "AWS 리전"
  type        = string
  default     = "ap-northeast-2"
}

variable "enable_aws_load_balancer_controller" {
  description = "AWS Load Balancer Controller 설치 여부"
  type        = bool
  default     = true
}

variable "aws_load_balancer_controller_version" {
  description = "AWS Load Balancer Controller 버전"
  type        = string
  default     = "1.6.2"
}

# Secrets Store CSI Driver
variable "enable_secrets_store_csi_driver" {
  description = "Secrets Store CSI Driver 설치 여부"
  type        = bool
  default     = false
}

variable "secrets_store_csi_driver_version" {
  description = "Secrets Store CSI Driver 버전"
  type        = string
  default     = "1.4.0"
}

variable "secrets_store_csi_driver_provider_aws_version" {
  description = "AWS Secrets Manager Provider 버전"
  type        = string
  default     = "0.3.6"
}

# EFS CSI Driver
variable "enable_efs_csi_driver" {
  description = "EFS CSI Driver 설치 여부"
  type        = bool
  default     = false
}

variable "efs_csi_driver_version" {
  description = "EFS CSI Driver 버전"
  type        = string
  default     = "3.0.3"
}

variable "create_efs_file_system" {
  description = "EFS 파일 시스템 생성 여부 (동적 프로비저닝용)"
  type        = bool
  default     = true
}

# Secrets Manager Access
variable "secrets_manager_secret_arns" {
  description = "접근 허용할 Secrets Manager ARN 목록"
  type        = list(string)
  default     = ["arn:aws:secretsmanager:*:*:secret:*"]
}

variable "secrets_manager_service_account_name" {
  description = "Secrets Manager 접근용 ServiceAccount 이름"
  type        = string
  default     = "test-app-sa"
}

variable "secrets_manager_service_account_namespace" {
  description = "Secrets Manager ServiceAccount 네임스페이스"
  type        = string
  default     = "default"
}
