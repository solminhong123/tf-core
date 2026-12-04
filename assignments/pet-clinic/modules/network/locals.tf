locals {
  namespace = var.namespace

  vpc = {
    name                 = "main"
    cidr_block           = "10.0.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
  }

  # 중간 프로젝트와 같은 CIDR · 가용 영역(a, c)을 사용한다
  # public  = ALB · NAT 게이트웨이, private = WAS(ASG)
  subnet = {
    "public-a" = {
      cidr_block              = "10.0.1.0/24"
      availability_zone       = "ap-northeast-2a"
      map_public_ip_on_launch = true
    }
    "public-c" = {
      cidr_block              = "10.0.2.0/24"
      availability_zone       = "ap-northeast-2c"
      map_public_ip_on_launch = true
    }
    "private-a" = {
      cidr_block              = "10.0.21.0/24"
      availability_zone       = "ap-northeast-2a"
      map_public_ip_on_launch = false
    }
    "private-c" = {
      cidr_block              = "10.0.22.0/24"
      availability_zone       = "ap-northeast-2c"
      map_public_ip_on_launch = false
    }
  }

  natgw = {
    name = "main"
  }
}
