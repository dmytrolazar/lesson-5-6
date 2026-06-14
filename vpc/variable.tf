variable "name" {
  description = "Ім'я для VPC"
  type        = string
}

variable "cidr" {
  description = "CIDR блок для VPC"
  type        = string
}

variable "azs" {
  description = "Список Availability Zones"
  type        = list(string)
}

variable "private_subnets" {
  description = "Список CIDR блоків для приватних підмереж (тут будуть EKS ноди)"
  type        = list(string)
}

variable "public_subnets" {
  description = "Список CIDR блоків для публічних підмереж (тут будуть NAT та Load Balancers)"
  type        = list(string)
}