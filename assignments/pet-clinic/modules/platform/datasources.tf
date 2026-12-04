# EC2 서비스가 역할을 맡을(AssumeRole) 수 있게 하는 신뢰 정책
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

# AWS 관리형 정책 (SSM 세션 매니저 접속용)
data "aws_iam_policy" "ssm_instance_core" {
  name = "AmazonSSMManagedInstanceCore"
}
