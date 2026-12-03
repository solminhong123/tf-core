# IAM 역할 (신뢰 정책: EC2가 이 역할을 맡을 수 있음)
resource "aws_iam_role" "this" {
  name               = "${local.namespace}-iamrole-${local.iamrole.name}"
  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamrole-${local.iamrole.name}"
  }
}

# 역할에 권한 정책(AmazonSSMManagedInstanceCore) 연결
resource "aws_iam_role_policy_attachment" "this" {
  role       = aws_iam_role.this.name
  policy_arn = local.iamrole.policy_arn
}

# 인스턴스 프로파일 (역할을 EC2에 끼우는 포장지)
resource "aws_iam_instance_profile" "this" {
  name = "${local.namespace}-profile-${local.iamrole.name}"
  role = aws_iam_role.this.name

  tags = {
    Name = "${local.namespace}-profile-${local.iamrole.name}"
  }
}

# 보안 그룹: 서비스 포트만 허용, SSH(22) 없음
resource "aws_security_group" "this" {
  name   = "${local.namespace}-sg-${local.instance.name}"
  vpc_id = local.vpc_id

  ingress {
    from_port   = var.service_port
    to_port     = var.service_port
    protocol    = "tcp"
    cidr_blocks = local.instance.allow_cidr
  }

  # 아웃바운드 전체 허용 (SSM 에이전트가 443으로 나가야 함)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-${local.instance.name}"
  }
}

# 앱 서버 EC2
resource "aws_instance" "this" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = data.aws_subnet.default_a.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.this.id]
  iam_instance_profile        = aws_iam_instance_profile.this.name

  # 부팅 시 WAS 설치 + systemd 등록 스크립트
  user_data_base64 = local.instance.user_data_base64
  # 스크립트가 바뀌면 인스턴스를 새로 만들어서 다시 실행되게 함
  user_data_replace_on_change = true

  depends_on = [aws_iam_role_policy_attachment.this]

  tags = {
    Name = "${local.namespace}-ec2-${local.instance.name}"
  }
}