# 인스턴스용 IAM Role: 신뢰 정책(EC2) + 권한 정책(SSM)
resource "aws_iam_role" "this" {
  name               = "${local.namespace}-iamrole-${local.iamrole.name}"
  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamrole-${local.iamrole.name}"
  }
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.this.name
  policy_arn = local.iamrole.policy_arn
}

# 인스턴스 프로파일: Launch Template이 이 이름으로 역할을 인스턴스에 붙인다
resource "aws_iam_instance_profile" "this" {
  name = "${local.namespace}-profile-${local.iamrole.name}"
  role = aws_iam_role.this.name

  tags = {
    Name = "${local.namespace}-profile-${local.iamrole.name}"
  }
}
