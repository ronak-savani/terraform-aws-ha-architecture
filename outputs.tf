output "vpc_id" {
  value = module.vpc.vpc_id
}

output "wan_public_subnets" {
  value = module.vpc.wan_public_subnets
}

output "mgmt_public_subnets" {
  value = module.vpc.mgmt_public_subnets
}

output "db_private_subnets" {
  value = module.vpc.db_private_subnets
}

output "lan_private_subnets" {
  value = module.vpc.lan_private_subnets
}

output "ha_private_subnets" {
  value = module.vpc.ha_private_subnets
}
