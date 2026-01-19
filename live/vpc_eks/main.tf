terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "eks" {
  source = "../../modules/eks"

  aws_region             = var.aws_region
  cluster_name           = var.cluster_name
  vpc_cidr               = var.vpc_cidr
  iam_user_name          = var.iam_user_name
  node_instance_type     = var.node_instance_type
  node_min_size          = var.node_min_size
  node_max_size          = var.node_max_size
  node_desired_size      = var.node_desired_size
  use_existing_resources = var.use_existing_resources
}
