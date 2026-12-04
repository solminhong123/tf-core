terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # Partial Backend: key는 env.<환경>.backend.hcl에서 지정한다
  #   terraform init -backend-config=env.dev.backend.hcl -reconfigure
  backend "s3" {
    bucket       = "tf-core-tfstate-kdt23"
    region       = "ap-northeast-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-northeast-2"

  default_tags {
    tags = {
      Organization = local.org
      Project      = local.project
      Environment  = local.environment
      ManagedBy    = "Terraform"
    }
  }
}
