# 기존 리소스 조회: VPC, 서브넷, AMI, IAM 정책  
data "aws_vpc" "default" {
  default = true
}

data "aws_subnet" "default_a" {
  vpc_id            = data.aws_vpc.default.id
  availability_zone = "ap-northeast-2a"
  default_for_az    = true
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  owners = ["amazon"]
}

#EC2 서비스가 이 역할을 "맡을(assume)" 수 있게 허용하는 신뢰 정책 문서
data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]
    effect  = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}
# AWS 관리형 정책 AmazonSSMManagedInstanceCore 조회 (ARN을 직접 쓰지 않으려고)
data "aws_iam_policy" "ssm_instance_core" {
  name = "AmazonSSMManagedInstanceCore"
}