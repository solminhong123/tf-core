# 모듈이 요구하는 Terraform · Provider 버전 (root와 같은 제약)
terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
