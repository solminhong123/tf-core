output "instance" {
  description = "앱 서버 정보"
  value = {
    (local.instance.name) = {
      id        = aws_instance.this.id
      public_ip = aws_instance.this.public_ip
      endpoint  = "http://${aws_instance.this.public_ip}:${var.service_port}"
    }
  }
}