module "vpc" {
  source = "./modules/vpc"

  vpc_cidr     = var.vpc_cidr
  project_name = var.project_name
}

module "security_groups" {
  source = "./modules/security_groups"
  vpc_id = module.vpc.vpc_id
}

# Network Interfaces

resource "aws_network_interface" "mgmt_fg_th_mrt_if_az1" {
  subnet_id       = module.vpc.mgmt_public_subnets.az1.subnet_id
  security_groups = [module.security_groups.mgmt_sg_th_mrt_sg_id]

  tags = {
    Name = "mgmt-fg-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "lan_fg_th_mrt_if_az1" {
  subnet_id       = module.vpc.lan_private_subnets.az1.subnet_id
  security_groups = [module.security_groups.lan_sg_th_mrt_sg_id]

  tags = {
    Name = "lan-fg-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "wan_fg_th_mrt_if_az1" {
  subnet_id       = module.vpc.wan_public_subnets.az1.subnet_id
  security_groups = [
    module.security_groups.aws_healthchecks_th_mrt_sg_id,
    module.security_groups.zepl_rudder_ports_sg_id,
    module.security_groups.zepl_trusted_sources_sg_id,
    module.security_groups.f5_xc_all_ipv4_sg_id
  ]

  tags = {
    Name = "wan-fg-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "ha_fg_th_mrt_if_az2" {
  subnet_id       = module.vpc.ha_private_subnets.az2.subnet_id
  security_groups = [module.security_groups.ha_sg_th_mrt_sg_id]

  tags = {
    Name = "ha-fg-${var.project_name}-if-az2"
  }
}

resource "aws_network_interface" "wan_fg_th_mrt_if_az2" {
  subnet_id       = module.vpc.wan_public_subnets.az2.subnet_id
  security_groups = [
    module.security_groups.aws_healthchecks_th_mrt_sg_id,
    module.security_groups.zepl_rudder_ports_sg_id,
    module.security_groups.zepl_trusted_sources_sg_id,
    module.security_groups.f5_xc_all_ipv4_sg_id
  ]

  tags = {
    Name = "wan-fg-${var.project_name}-if-az2"
  }
}

resource "aws_network_interface" "pxy_m1_th_mrt_if_az1" {
  subnet_id       = module.vpc.lan_private_subnets.az1.subnet_id
  security_groups = [module.security_groups.lan_sg_th_mrt_sg_id]

  tags = {
    Name = "pxy-m1-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "rds_network_interface_mysql_az2" {
  subnet_id       = module.vpc.db_private_subnets.az2.subnet_id
  security_groups = [module.security_groups.th_mrt_db_prd_sg_id]

  tags = {
    Name = "RDSNetworkInterface-mysql-${var.project_name}-az2"
  }
}

resource "aws_network_interface" "ctrl_m1_fg_th_mrt_if_az1" {
  subnet_id       = module.vpc.lan_private_subnets.az1.subnet_id
  security_groups = [module.security_groups.lan_sg_th_mrt_sg_id]

  tags = {
    Name = "ctrl-m1-fg-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "mgmt_fg_th_mrt_if_az2" {
  subnet_id       = module.vpc.mgmt_public_subnets.az2.subnet_id
  security_groups = [module.security_groups.mgmt_sg_th_mrt_sg_id]

  tags = {
    Name = "mgmt-fg-${var.project_name}-if-az2"
  }
}

resource "aws_network_interface" "rds_network_interface_mysql_az1" {
  subnet_id       = module.vpc.db_private_subnets.az1.subnet_id
  security_groups = [module.security_groups.th_mrt_db_prd_sg_id]

  tags = {
    Name = "RDSNetworkInterface-MYSQL-${var.project_name}-az1"
  }
}

resource "aws_network_interface" "ha_fg_th_mrt_if_az1" {
  subnet_id       = module.vpc.ha_private_subnets.az1.subnet_id
  security_groups = [module.security_groups.ha_sg_th_mrt_sg_id]

  tags = {
    Name = "ha-fg-${var.project_name}-if-az1"
  }
}

resource "aws_network_interface" "lan_fg_th_mrt_if_az2" {
  subnet_id       = module.vpc.lan_private_subnets.az2.subnet_id
  security_groups = [module.security_groups.lan_sg_th_mrt_sg_id]

  tags = {
    Name = "lan-fg-${var.project_name}-if-az2"
  }
}

module "rds" {
  source = "./modules/rds"

  subnet_ids   = [
    module.vpc.db_private_subnets.az1.subnet_id,
    module.vpc.db_private_subnets.az2.subnet_id
  ]
  db_password           = var.test_mysql_password
  allocated_storage     = var.test_mysql_allocated_storage
  max_allocated_storage = var.test_mysql_max_allocated_storage
  instance_class        = var.test_mysql_instance_class
  db_name               = var.test_mysql_db_name
  username              = var.test_mysql_username
  engine_version        = var.test_mysql_engine_version
  identifier            = var.test_mysql_identifier
}