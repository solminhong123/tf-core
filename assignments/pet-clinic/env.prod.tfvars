# prod 환경 값 (terraform plan -var-file=env.prod.tfvars)
env = "prod"

infra_lt_instance_type     = "t3.small"
infra_asg_min_size         = 2
infra_asg_max_size         = 4
infra_asg_desired_capacity = 2
