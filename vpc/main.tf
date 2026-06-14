module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = var.name
  cidr = var.cidr

  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets

  # Вмикаємо NAT Gateway для того, щоб приватні підмережі мали доступ до інтернету (необхідно для EKS)
  enable_nat_gateway   = true
  single_nat_gateway   = true # Використовуємо один NAT для економії коштів (Free Tier / Test)
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Спеціальні теги, які потрібні Kubernetes (AWS Load Balancer Controller) для виявлення підмереж
  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }
}