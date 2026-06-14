output "vpc_id" {
  description = "ID створеної VPC"
  value       = module.vpc.vpc_id
}

output "private_subnets" {
  description = "Список ID приватних підмереж (для Worker Nodes EKS)"
  value       = module.vpc.private_subnets
}

output "public_subnets" {
  description = "Список ID публічних підмереж (для Load Balancers)"
  value       = module.vpc.public_subnets
}