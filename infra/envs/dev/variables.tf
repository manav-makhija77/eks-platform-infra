variable "aws_region" {
  type    = string
  default = "ap-southeast-2"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "cluster_name" {
  type    = string
  default = "manav-eks-dev"
}

variable "kubernetes_version" {
  type    = string
  default = "1.31"
}
