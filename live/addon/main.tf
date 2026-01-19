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

  aws_region                             = var.aws_region
  cluster_name                           = data.terraform_remote_state.vpc_eks.outputs.cluster_name
  vpc_id                                 = data.terraform_remote_state.vpc_eks.outputs.vpc_id
  oidc_provider_arn                      = data.aws_iam_openid_connect_provider.cluster.arn
  enable_aws_load_balancer_controller    = var.enable_aws_load_balancer_controller
  aws_load_balancer_controller_version   = var.aws_load_balancer_controller_version
}
