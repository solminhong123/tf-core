output "lb" {
  description = "ALB (이름을 키로 한 객체)"
  value = {
    (local.lb.name) = {
      dns_name          = aws_lb.this.dns_name
      listener_port     = aws_lb_listener.this.port
      target_group_arn  = aws_lb_target_group.this.arn
      security_group_id = aws_security_group.lb.id
    }
  }
}

output "iam" {
  description = "인스턴스용 IAM (이름을 키로 한 객체)"
  value = {
    (local.iamrole.name) = {
      role_name             = aws_iam_role.this.name
      instance_profile_name = aws_iam_instance_profile.this.name
    }
  }

  # 정책 연결이 끝난 뒤에 프로파일을 넘겨, 권한 없는 인스턴스가 뜨지 않게 한다
  depends_on = [aws_iam_role_policy_attachment.ssm]
}
