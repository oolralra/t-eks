output "cluster_name" {
  description = "EKS 클러스터 이름"
  value       = module.eks.cluster_name
}

output "cluster_endpoint" {
  description = "EKS 클러스터 엔드포인트"
  value       = module.eks.cluster_endpoint
}

output "cluster_arn" {
  description = "EKS 클러스터 ARN"
  value       = module.eks.cluster_arn
}

output "cluster_version" {
  description = "EKS 클러스터 버전"
  value       = module.eks.cluster_version
}

output "cluster_certificate_authority_data" {
  description = "클러스터 CA 데이터"
  value       = module.eks.cluster_certificate_authority_data
  sensitive   = true
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.eks.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = module.eks.vpc_cidr
}

output "private_subnets" {
  description = "Private 서브넷 ID 리스트"
  value       = module.eks.private_subnets
}

output "public_subnets" {
  description = "Public 서브넷 ID 리스트"
  value       = module.eks.public_subnets
}

output "kubectl_config_command" {
  description = "kubectl 설정 명령어"
  value       = module.eks.kubectl_config_command
}
