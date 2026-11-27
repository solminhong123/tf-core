terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
        #version = "6.0"
        #version = "= 6.0"
        #version= "=> 6.0, < 7.0"
        #version = ">= 7.0" -> 최신버전이 6.74여서 존재하지않음.

    }
  }
}

provider "aws" {
  region = "ap-northeast-2"
}