output "alb_port" {
  value = variable.alb_port
}

output "ha_mode" {
  value = variable.ha_mode
}

output "subnets_cidrs" {
  value = variable.subnets_cidrs
}

output "instance_config" {
  value = variable.instance_config
}

output "namespace" {
  value = local.namespace
}