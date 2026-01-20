output "vpc_id" {
  value = aws_vpc.main.id
}

output "wan_public_subnets" {
  value = {
    az1 = {
      subnet_id      = aws_subnet.wan_public_a.id
      route_table_id = aws_route_table.wan_public_a.id
    }
    az2 = {
      subnet_id      = aws_subnet.wan_public_b.id
      route_table_id = aws_route_table.wan_public_b.id
    }
  }
}

output "mgmt_public_subnets" {
  value = {
    az1 = {
      subnet_id      = aws_subnet.mgmt_public_a.id
      route_table_id = aws_route_table.mgmt_public_a.id
    }
    az2 = {
      subnet_id      = aws_subnet.mgmt_public_b.id
      route_table_id = aws_route_table.mgmt_public_b.id
    }
  }
}

output "db_private_subnets" {
  value = {
    az1 = {
      subnet_id      = aws_subnet.db_private_a.id
      route_table_id = aws_route_table.db_private_a.id
    }
    az2 = {
      subnet_id      = aws_subnet.db_private_b.id
      route_table_id = aws_route_table.db_private_b.id
    }
  }
}

output "lan_private_subnets" {
  value = {
    az1 = {
      subnet_id      = aws_subnet.lan_private_a.id
      route_table_id = aws_route_table.lan_private_a.id
    }
    az2 = {
      subnet_id      = aws_subnet.lan_private_b.id
      route_table_id = aws_route_table.lan_private_b.id
    }
  }
}

output "ha_private_subnets" {
  value = {
    az1 = {
      subnet_id      = aws_subnet.ha_private_a.id
      route_table_id = aws_route_table.ha_private_a.id
    }
    az2 = {
      subnet_id      = aws_subnet.ha_private_b.id
      route_table_id = aws_route_table.ha_private_b.id
    }
  }
}