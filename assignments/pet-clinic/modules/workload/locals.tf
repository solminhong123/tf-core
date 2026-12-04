locals {
  namespace = var.namespace
  vpc_id    = var.vpc_id

  asg = {
    name = "app"

    # env factor: 환경마다 다르므로 root에서 입력받는다
    min_size         = var.asg_min_size
    max_size         = var.asg_max_size
    desired_capacity = var.asg_desired_capacity

    subnet_ids        = var.asg_subnet_ids
    target_group_arns = var.asg_target_group_arns

    # ALB 헬스 체크 결과로 인스턴스 상태를 판단한다
    health_check_type         = "ELB"
    health_check_grace_period = 300 # 부팅 후 설치(dnf · pip)가 끝날 때까지 기다리는 시간

    deploy_version = var.asg_deploy_version

    instance_refresh = {
      strategy               = "Rolling"
      min_healthy_percentage = 100 # 새 인스턴스가 healthy가 된 뒤에 기존 인스턴스를 내린다
      max_healthy_percentage = 200
      instance_warmup        = 120
    }
  }

  lt = {
    name          = "app"
    image_id      = data.aws_ami.amazon_linux.id
    instance_type = var.lt_instance_type

    user_data = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
      server_port = var.lt_service_port
      app_repo    = "https://github.com/ayeong-kim/was_2.git"
      app_branch  = "main"
    }))

    allow_access = {
      port               = var.lt_service_port
      security_group_ids = var.lt_allow_access_security_group_ids
    }
  }
}
