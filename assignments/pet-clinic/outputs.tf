output "endpoint" {
  description = "ALB 접속 주소"
  value       = "http://${module.platform.lb["app"].dns_name}"
}

output "asg" {
  description = "ASG 이름과 현재 배포 버전 (instance refresh 확인용)"
  value = {
    name           = module.workload.asg["app"].name
    deploy_version = module.workload.asg["app"].deploy_version
  }
}