terraform {
  backend "s3" {
    bucket         = "mlops-tfstate-dmytrolazar"
    key            = "eks-vpc-cluster/root/terraform.tfstate"
    region         = "eu-central-1"
    # dynamodb_table = "terraform-locks"
  }
}