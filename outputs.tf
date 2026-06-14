output "vpc_id" {
  description = "ID створеної VPC"
  value       = module.vpc.vpc_id
}

output "cluster_name" {
  description = "Ім'я EKS кластера"
  value       = module.eks.cluster_name
}

output "kubectl_config_command" {
  description = "Команда для налаштування доступу kubectl до EKS кластера"
  value       = "aws eks --region ${var.region} update-kubeconfig --name ${module.eks.cluster_name}"
}