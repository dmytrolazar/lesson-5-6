module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  # Дозволяємо публічний доступ до API кластера (щоб можна було підключитись через kubectl)
  cluster_endpoint_public_access = true

  # Беремо дані про VPC та підмережі зі змінних (передаються з кореневого модуля)
  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  eks_managed_node_groups = {
    # Група 1: Для звичайних CPU задач
    cpu_nodes = {
      min_size     = 1
      max_size     = 2
      desired_size = 1

      instance_types = ["t3.micro"]
      capacity_type  = "ON_DEMAND"
    }

    # Група 2: Симуляція групи для GPU задач
    # Примітка: Використовуємо t3.micro щоб залишитися в рамках Free Tier. 
    # Для реальних GPU тут мали б бути типи на зразок g4dn.xlarge або p3.2xlarge
    gpu_nodes = {
      min_size     = 1
      max_size     = 2
      desired_size = 1

      instance_types = ["t3.micro"] 
      capacity_type  = "ON_DEMAND"
      
      # labels = {
      #   "accelerator" = "nvidia-gpu"
      # }
    }
  }

  # Дозволяє автоматично додати поточного IAM користувача (який робить terraform apply) 
  # як адміністратора кластера, щоб kubectl працював одразу
  enable_cluster_creator_admin_permissions = true
}