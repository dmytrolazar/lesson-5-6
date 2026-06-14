module "vpc" {
  source = "./vpc"

  name            = "${var.project_name}-vpc"
  cidr            = var.vpc_cidr
  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
}

module "eks" {
  source = "./eks"

  cluster_name    = "${var.project_name}-cluster"
  cluster_version = "1.31"

  # Передаємо змінні з модуля vpc
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  # Явне вказування залежності: EKS почне створюватися лише після завершення VPC
  depends_on = [module.vpc]
}