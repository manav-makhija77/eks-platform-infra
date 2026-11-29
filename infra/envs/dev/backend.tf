terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "tf-state-eks-manav-77"
    key          = "dev/eks/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.80"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "eks-gitops-platform"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Owner       = "Manav"
    }
  }
}
