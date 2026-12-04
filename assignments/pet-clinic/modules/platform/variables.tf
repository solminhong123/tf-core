variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "vpc_id" {
  description = "ALB · Target Group을 만들 VPC (network 출력)"
  type        = string
}

variable "vpc_cidr_block" {
  description = "ALB 아웃바운드를 VPC 내부로 제한할 때 쓰는 CIDR (network 출력)"
  type        = string
}

variable "lb_subnets" {
  description = "ALB를 둘 public 서브넷 ID 목록 (network 출력)"
  type        = list(string)
}

variable "lb_listener_port" {
  description = "ALB 리스너 포트"
  type        = number
}

variable "lb_target_group_port" {
  description = "Target Group 포트 = 애플리케이션 서비스 포트"
  type        = number
}

variable "lb_health_check_path" {
  description = "Target Group 헬스 체크 경로"
  type        = string
}
