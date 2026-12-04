resource "aws_launch_template" "this" {
  name                   = "${local.namespace}-lt-${local.lt.name}"
  image_id               = local.lt.image_id
  instance_type          = local.lt.instance_type
  vpc_security_group_ids = [aws_security_group.instance.id]
  update_default_version = true

  iam_instance_profile {
    name = var.lt_instance_profile_name
  }

  user_data = local.lt.user_data

  # IMDSv2 강제
  metadata_options {
    http_tokens = "required"
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${local.namespace}-ec2-${local.lt.name}"
    }
  }

  tags = {
    Name = "${local.namespace}-lt-${local.lt.name}"
  }
}

resource "aws_autoscaling_group" "this" {
  name = "${local.namespace}-asg-${local.asg.name}"

  min_size            = local.asg.min_size
  max_size            = local.asg.max_size
  desired_capacity    = local.asg.desired_capacity
  vpc_zone_identifier = local.asg.subnet_ids

  # 새 인스턴스를 Target Group에 자동 등록
  target_group_arns = local.asg.target_group_arns

  health_check_type         = local.asg.health_check_type
  health_check_grace_period = local.asg.health_check_grace_period

  launch_template {
    id      = aws_launch_template.this.id
    version = aws_launch_template.this.latest_version
  }

  # 배포 버전 태그(DeployVersion)가 바뀌면 인스턴스를 순차 교체한다
  instance_refresh {
    strategy = local.asg.instance_refresh.strategy
    triggers = ["tag"]

    preferences {
      min_healthy_percentage = local.asg.instance_refresh.min_healthy_percentage
      max_healthy_percentage = local.asg.instance_refresh.max_healthy_percentage
      instance_warmup        = local.asg.instance_refresh.instance_warmup
    }
  }

  tag {
    key                 = "DeployVersion"
    value               = local.asg.deploy_version
    propagate_at_launch = true
  }
}

# 인스턴스 보안 그룹: 서비스 포트(8000)는 ALB 보안 그룹에서만 허용
resource "aws_security_group" "instance" {
  name   = "${local.namespace}-sg-instance-${local.lt.name}"
  vpc_id = local.vpc_id

  ingress {
    from_port       = local.lt.allow_access.port
    to_port         = local.lt.allow_access.port
    protocol        = "tcp"
    security_groups = local.lt.allow_access.security_group_ids
  }

  # 아웃바운드: HTTPS만 (dnf 저장소 · GitHub · PyPI · SSM 모두 443, NAT 경유)
  egress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-${local.lt.name}"
  }
}
