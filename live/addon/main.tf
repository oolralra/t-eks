terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.11"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# vpc_eks의 state에서 outputs 가져오기
data "terraform_remote_state" "vpc_eks" {
  backend = "local"
  
  config = {
    path = "../vpc_eks/terraform.tfstate"
  }
}

# VPC CIDR 가져오기
data "aws_vpc" "main" {
  id = data.terraform_remote_state.vpc_eks.outputs.vpc_id
}

# EKS 클러스터 정보 가져오기
data "aws_eks_cluster" "cluster" {
  name = data.terraform_remote_state.vpc_eks.outputs.cluster_name
}

data "aws_eks_cluster_auth" "cluster" {
  name = data.terraform_remote_state.vpc_eks.outputs.cluster_name
}

# OIDC Provider ARN 가져오기
data "aws_iam_openid_connect_provider" "cluster" {
  url = data.aws_eks_cluster.cluster.identity[0].oidc[0].issuer
}

provider "kubernetes" {
  host                   = data.aws_eks_cluster.cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

provider "helm" {
  kubernetes {
    host                   = data.aws_eks_cluster.cluster.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

module "addon" {
  source = "../../modules/addon"

  aws_region                                    = var.aws_region
  cluster_name                                  = data.terraform_remote_state.vpc_eks.outputs.cluster_name
  vpc_id                                        = data.terraform_remote_state.vpc_eks.outputs.vpc_id
  vpc_cidr                                      = data.aws_vpc.main.cidr_block
  private_subnet_ids                            = data.terraform_remote_state.vpc_eks.outputs.private_subnets
  oidc_provider_arn                             = data.aws_iam_openid_connect_provider.cluster.arn
  enable_aws_load_balancer_controller           = var.enable_aws_load_balancer_controller
  aws_load_balancer_controller_version          = var.aws_load_balancer_controller_version
  enable_secrets_store_csi_driver               = var.enable_secrets_store_csi_driver
  secrets_store_csi_driver_version              = var.secrets_store_csi_driver_version
  secrets_store_csi_driver_provider_aws_version = var.secrets_store_csi_driver_provider_aws_version
  enable_efs_csi_driver                         = var.enable_efs_csi_driver
  efs_csi_driver_version                        = var.efs_csi_driver_version
  create_efs_file_system                        = var.create_efs_file_system
  secrets_manager_secret_arns                   = var.secrets_manager_secret_arns
  secrets_manager_service_account_name          = var.secrets_manager_service_account_name
  secrets_manager_service_account_namespace     = var.secrets_manager_service_account_namespace
}
