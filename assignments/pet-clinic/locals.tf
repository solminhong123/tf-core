locals {
  org       = "tf-core"
  project   = "petclinic"
  namespace = local.project

  vpc_id = data.aws_vpc.default.id

  # IAM에 사용할 값
  iamrole = {
    name = "ec2-ssm"

    # 신뢰 정책 (누가 이 역할을 쓸 수 있나: EC2)
    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

    # 권한 정책 (이 역할로 뭘 할 수 있나: SSM)
    policy_arn = data.aws_iam_policy.ssm_instance_core.arn
  }

  # 인스턴스에 사용할 값
  instance = {
    name       = "app"
    allow_cidr = ["0.0.0.0/0"]
  }
}