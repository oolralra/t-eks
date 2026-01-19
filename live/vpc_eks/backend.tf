terraform {
  backend "local" {
    path = "../vpc_eks/terraform.tfstate"
  }
}
