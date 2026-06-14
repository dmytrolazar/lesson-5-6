variable "project_name" {
  description = "Базове ім'я для всіх ресурсів проєкту"
  type        = string
  default     = "mlops-lesson-5"
}

variable "region" {
  description = "AWS регіон"
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "CIDR блок для VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "private_subnets" {
  description = "Приватні підмережі"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnets" {
  description = "Публічні підмережі"
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}