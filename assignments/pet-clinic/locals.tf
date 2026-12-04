locals {
  org         = "tf-core"
  project     = "petclinic"
  environment = var.env

  namespace = "${local.project}-${local.environment}" # 예: petclinic-dev

  infra = {
    lb = {
      listener_port     = var.infra_lb_listener_port
      health_check_path = "/health" # infra fact: WAS의 헬스 체크 엔드포인트 (DB 없이 200 응답)
    }

    lt = {
      instance_type = var.infra_lt_instance_type
      service_port  = var.infra_lt_service_port
    }

    asg = {
      min_size         = var.infra_asg_min_size
      max_size         = var.infra_asg_max_size
      desired_capacity = var.infra_asg_desired_capacity
      deploy_version   = var.infra_asg_deploy_version
    }
  }
}
