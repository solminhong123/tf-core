# ── 환경 ─────────────────────────────────────────────
variable "env" {
  description = "배포 환경 (env.dev.tfvars · env.prod.tfvars에서 지정)"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env는 dev, prod 중 하나여야 합니다."
  }
}

# ── 공통 값 (terraform.tfvars) ───────────────────────
variable "infra_lb_listener_port" {
  description = "ALB 리스너 포트"
  type        = number
}

variable "infra_lt_service_port" {
  description = "애플리케이션 서비스 포트"
  type        = number

  validation {
    condition     = var.infra_lt_service_port >= 1 && var.infra_lt_service_port <= 65535 && floor(var.infra_lt_service_port) == var.infra_lt_service_port
    error_message = "infra_lt_service_port는 1~65535 사이의 정수여야 합니다."
  }
}

variable "infra_asg_deploy_version" {
  description = "배포 버전. 바꾸면 instance refresh로 인스턴스가 순차 교체된다"
  type        = string
}

# ── 환경별 값 (env.dev.tfvars · env.prod.tfvars) ─────
variable "infra_lt_instance_type" {
  description = "WAS 인스턴스 유형"
  type        = string

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.infra_lt_instance_type)
    error_message = "infra_lt_instance_type은 t3.micro, t3.small 중 하나여야 합니다."
  }
}

variable "infra_asg_min_size" {
  description = "ASG 최소 인스턴스 수"
  type        = number
}

variable "infra_asg_max_size" {
  description = "ASG 최대 인스턴스 수"
  type        = number
}

variable "infra_asg_desired_capacity" {
  description = "ASG 희망 인스턴스 수"
  type        = number

  validation {
    condition     = var.infra_asg_desired_capacity >= 1
    error_message = "infra_asg_desired_capacity는 1 이상이어야 합니다."
  }
}
