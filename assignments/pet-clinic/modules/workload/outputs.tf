output "asg" {
  description = "Auto Scaling Group (이름을 키로 한 객체)"
  value = {
    (local.asg.name) = {
      name           = aws_autoscaling_group.this.name
      arn            = aws_autoscaling_group.this.arn
      deploy_version = local.asg.deploy_version
    }
  }
}

output "lt" {
  description = "Launch Template (이름을 키로 한 객체)"
  value = {
    (local.lt.name) = {
      id             = aws_launch_template.this.id
      latest_version = aws_launch_template.this.latest_version
    }
  }
}

output "security_group" {
  description = "인스턴스 보안 그룹 (이름을 키로 한 객체)"
  value = {
    "instance" = {
      id = aws_security_group.instance.id
    }
  }
}
