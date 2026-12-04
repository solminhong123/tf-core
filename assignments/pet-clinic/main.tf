# 계층 연결은 이 파일에서만 한다: network → platform → workload (단방향)

module "network" {
  source = "./modules/network"

  namespace = local.namespace
}

module "platform" {
  source = "./modules/platform"

  namespace = local.namespace

  vpc_id         = module.network.vpc["main"].id
  vpc_cidr_block = module.network.vpc["main"].cidr_block

  lb_subnets           = [module.network.subnet["public-a"].id, module.network.subnet["public-c"].id]
  lb_listener_port     = local.infra.lb.listener_port
  lb_target_group_port = local.infra.lt.service_port
  lb_health_check_path = local.infra.lb.health_check_path
}

module "workload" {
  source = "./modules/workload"

  namespace = local.namespace

  vpc_id = module.network.vpc["main"].id

  asg_subnet_ids        = [module.network.subnet["private-a"].id, module.network.subnet["private-c"].id]
  asg_target_group_arns = [module.platform.lb["app"].target_group_arn]
  asg_deploy_version    = local.infra.asg.deploy_version
  asg_min_size          = local.infra.asg.min_size
  asg_max_size          = local.infra.asg.max_size
  asg_desired_capacity  = local.infra.asg.desired_capacity

  lt_instance_type                   = local.infra.lt.instance_type
  lt_instance_profile_name           = module.platform.iam["instance"].instance_profile_name
  lt_service_port                    = local.infra.lt.service_port
  lt_allow_access_security_group_ids = [module.platform.lb["app"].security_group_id]
}
