locals {
  namespace = var.namespace
  vpc_id    = var.vpc_id

  lb = {
    name               = "app"
    internal           = false
    load_balancer_type = "application"
    subnets            = var.lb_subnets

    listener = {
      port        = var.lb_listener_port
      protocol    = "HTTP"
      cidr_blocks = ["0.0.0.0/0"]
    }

    target_group = {
      port                 = var.lb_target_group_port
      protocol             = "HTTP"
      target_type          = "instance"
      deregistration_delay = 30

      health_check = {
        path                = var.lb_health_check_path
        port                = "traffic-port" # 대상 포트(8000)로 검사
        protocol            = "HTTP"
        matcher             = "200"
        healthy_threshold   = 2
        unhealthy_threshold = 3
        timeout             = 5
        interval            = 15
      }
    }

    # ALB → 인스턴스 방향: VPC 안의 서비스 포트로만 나간다
    egress = {
      port        = var.lb_target_group_port
      cidr_blocks = [var.vpc_cidr_block]
    }
  }

  iamrole = {
    name               = "instance"
    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
    policy_arn         = data.aws_iam_policy.ssm_instance_core.arn
  }
}
