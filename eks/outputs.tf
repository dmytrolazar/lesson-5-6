output "cluster_endpoint" {
  description = "Ендпоінт для API сервера EKS кластера"
  value       = module.eks.cluster_endpoint
}

output "cluster_name" {
  description = "Ім'я створеного EKS кластера"
  value       = module.eks.cluster_name
}

output "cluster_security_group_id" {
  description = "ID Security Group, яка прикріплена до кластера"
  value       = module.eks.cluster_security_group_id
}