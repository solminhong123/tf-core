terraform {
  required_providers {
    aws = {
        
    }
  }
}

provider "aws" {
  region = "ap-northeast-2"
}

resource "aws_security_group" "web1" {
  name = "tf-core-lab01-sg-web1"
}

resource "aws_security_group" "we2" {
  name = "tf-core-lab01-sg-web2"
}