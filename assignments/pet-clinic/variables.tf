variable "instance_type" {
  description = "앱 서버 인스턴스 유형"
  type        = string
  default     = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "instance_type은 t3.micro, t3.small 중 하나여야 합니다."
  }
}

variable "service_port" {
  description = "애플리케이션 서비스 포트"
  type        = number
  default     = 8000

  validation {
    condition     = var.service_port >= 1 && var.service_port <= 65535 && floor(var.service_port) == var.service_port
    error_message = "service_port는 1~65535 사이의 정수여야 합니다."
  }
}