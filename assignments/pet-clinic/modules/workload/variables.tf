variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "vpc_id" {
  description = "인스턴스 보안 그룹을 만들 VPC (network 출력)"
  type        = string
}

variable "asg_subnet_ids" {
  description = "ASG가 인스턴스를 띄울 private 서브넷 ID 목록 (network 출력)"
  type        = list(string)
}

variable "asg_target_group_arns" {
  description = "ASG 인스턴스를 자동 등록할 Target Group ARN 목록 (platform 출력)"
  type        = list(string)
}

variable "asg_min_size" {
  description = "ASG 최소 인스턴스 수 (env factor)"
  type        = number
}

variable "asg_max_size" {
  description = "ASG 최대 인스턴스 수 (env factor)"
  type        = number
}

variable "asg_desired_capacity" {
  description = "ASG 희망 인스턴스 수 (env factor)"
  type        = number
}

variable "asg_deploy_version" {
  description = "배포 버전. 바꾸면 ASG 태그가 바뀌어 instance refresh가 실행된다"
  type        = string
}

variable "lt_instance_type" {
  description = "인스턴스 유형"
  type        = string
}

variable "lt_instance_profile_name" {
  description = "인스턴스 프로파일 이름 (platform 출력)"
  type        = string
}

variable "lt_service_port" {
  description = "애플리케이션 서비스 포트"
  type        = number
}

variable "lt_allow_access_security_group_ids" {
  description = "서비스 포트 접근을 허용할 보안 그룹 ID 목록 = ALB 보안 그룹 (platform 출력)"
  type        = list(string)
}
