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
