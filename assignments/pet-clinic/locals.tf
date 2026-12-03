locals {
  org       = "tf-core"
  project   = "petclinic"
  namespace = local.project
  vpc_id    = data.aws_vpc.default.id

  iamrole = {
    name               = "ec2-ssm"
    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
    policy_arn         = data.aws_iam_policy.ssm_instance_core.arn
  }

  instance = {
    name       = "app"
    allow_cidr = ["0.0.0.0/0"]

    # 템플릿의 ${server_port}, ${app_repo}, ${app_branch} 자리에 값을 채워 넣음
    user_data_base64 = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
      server_port = var.service_port
      app_repo    = "https://github.com/ayeong-kim/was_2.git"
      app_branch  = "main"
    }))
  }
}