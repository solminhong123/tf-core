terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-northeast-2"
    default_tags {
        tags = {
        Organization = local.org
        Project      = local.project
        ManagedBy    = "Terraform"
        }
    }
}

locals {
  org = "tf-core"
  project = "as01"
  namespace = "${local.org}-${local.project}"
  
  VPC = {
    name = "main"
    cidr_block = "10.0.0.0/16"
  }
  
  


}

  resource "aws_security_group" "web" {
    name = "${local.namespace.project}-web-security group"
    description = "as01 web security group"
  }

