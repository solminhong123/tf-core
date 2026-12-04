locals {
  org       = "tf-core"
  project   = "petclinic"
  namespace = local.project

  infra = {
    lb = {
      listener_port     = 80
      health_check_path = "/health" # WAS의 헬스 체크 엔드포인트 (DB 없이 200 응답)
    }

    lt = {
      instance_type = var.instance_type
      service_port  = var.service_port
    }

    asg = {
      deploy_version = "1.0.1" # 바꾸면 instance refresh로 인스턴스가 순차 교체된다
    }
  }
}
