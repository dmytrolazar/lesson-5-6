variable "cluster_name" {
  description = "Ім'я EKS кластера"
  type        = string
}

variable "cluster_version" {
  description = "Версія Kubernetes"
  type        = string
  default     = "1.31"
}

variable "vpc_id" {
  description = "ID VPC, де буде розгорнуто кластер"
  type        = string
}

variable "subnet_ids" {
  description = "Список ID приватних підмереж для Worker Nodes"
  type        = list(string)
}