resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "${var.project_name}-vpc"
    Project = var.project_name
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.project_name}-IG"
  }
}

data "aws_availability_zones" "available" {}

# wan Public Subnet AZ-a
resource "aws_subnet" "wan_public_a" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/27"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "wan-fg-sub-${var.project_name}-az1"
  }
}

# wanPublic Subnet AZ-b
resource "aws_subnet" "wan_public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.6.0/27"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "wan-fg-sub-${var.project_name}-az2"
  }
}

#mgmt public Subnet AZ-a 
 resource "aws_subnet" "mgmt_public_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.4.0/28"
  availability_zone = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "mgmt-fg-sub-${var.project_name}-az1"
  }
}

# mgmt public Subnet AZ-b
resource "aws_subnet" "mgmt_public_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.9.0/28"
  availability_zone = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "mgmt-fg-sub-${var.project_name}-az2"
  }
}

# DB Private Subnet AZ-a
resource "aws_subnet" "db_private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.11.0/27"
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "prd-db-sub-${var.project_name}-az1"
  }
}

# DB Private Subnet AZ-b
resource "aws_subnet" "db_private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.12.0/27"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "prd-db-sub-${var.project_name}-az2"
  }
}

# lan Private Subnet AZ-a
resource "aws_subnet" "lan_private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/26"
  availability_zone = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "lan-fg-sub-${var.project_name}-az1"
  }
}

# lan Private Subnet AZ-b
resource "aws_subnet" "lan_private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.7.0/26"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "lan-fg-sub-${var.project_name}-az2"
  }
}

# HA Private Subnet AZ-a
resource "aws_subnet" "ha_private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.3.0/28"
  availability_zone = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "ha-fg-sub-${var.project_name}-az1"
  }
}

# HA Private Subnet AZ-b
resource "aws_subnet" "ha_private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.8.0/28"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name = "ha-fg-sub-${var.project_name}-az2"
  }
}

# Public Route Table for WAN subnet AZ-a
resource "aws_route_table" "wan_public_a" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block      = "0.0.0.0/0"
    gateway_id      = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "rt-wan-fg-${var.project_name}-az1"
  }
}

# Associate WAN public subnet AZ-a with its route table
resource "aws_route_table_association" "wan_public_a" {
  subnet_id      = aws_subnet.wan_public_a.id
  route_table_id = aws_route_table.wan_public_a.id
}

# Public Route Table for WAN subnet AZ-b
resource "aws_route_table" "wan_public_b" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block      = "0.0.0.0/0"
    gateway_id      = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "rt-wan-fg-${var.project_name}-az2"
  }
}

# Associate WAN public subnet AZ-b with its route table
resource "aws_route_table_association" "wan_public_b" {
  subnet_id      = aws_subnet.wan_public_b.id
  route_table_id = aws_route_table.wan_public_b.id
}

# Public Route Table for MGMT subnet AZ-a
resource "aws_route_table" "mgmt_public_a" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block      = "0.0.0.0/0"
    gateway_id      = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "rt-mgmt-fg-${var.project_name}-az1"
  }
}

# Associate MGMT public subnet AZ-a with its route table
resource "aws_route_table_association" "mgmt_public_a" {
  subnet_id      = aws_subnet.mgmt_public_a.id
  route_table_id = aws_route_table.mgmt_public_a.id
}

# Public Route Table for MGMT subnet AZ-b
resource "aws_route_table" "mgmt_public_b" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block      = "0.0.0.0/0"
    gateway_id      = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "rt-mgmt-fg-${var.project_name}-az2"
  }
}

# Associate MGMT public subnet AZ-b with its route table
resource "aws_route_table_association" "mgmt_public_b" {
  subnet_id      = aws_subnet.mgmt_public_b.id
  route_table_id = aws_route_table.mgmt_public_b.id
}

# Private Route Table for DB subnet AZ-a
resource "aws_route_table" "db_private_a" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rt-prd-db-${var.project_name}-az1"
  }
}

# Associate DB private subnet AZ-a with its route table
resource "aws_route_table_association" "db_private_a" {
  subnet_id      = aws_subnet.db_private_a.id
  route_table_id = aws_route_table.db_private_a.id
}

# Private Route Table for DB subnet AZ-b
resource "aws_route_table" "db_private_b" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rt-prd-db-${var.project_name}-az2"
  }
}

# Associate DB private subnet AZ-b with its route table
resource "aws_route_table_association" "db_private_b" {
  subnet_id      = aws_subnet.db_private_b.id
  route_table_id = aws_route_table.db_private_b.id
}

# Public Route Table for for LAN subnet AZ-a
resource "aws_route_table" "lan_private_a" {
  vpc_id = aws_vpc.main.id
  route {
      cidr_block      = "0.0.0.0/0"
      gateway_id      = aws_internet_gateway.igw.id
    }
  tags = {
    Name = "rt-lan-fg-${var.project_name}-az1"
  }
}

# Associate LAN private subnet AZ-a with its route table
resource "aws_route_table_association" "lan_private_a" {
  subnet_id      = aws_subnet.lan_private_a.id
  route_table_id = aws_route_table.lan_private_a.id
}

# Private Route Table for LAN subnet AZ-b
resource "aws_route_table" "lan_private_b" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rt-lan-fg-${var.project_name}-az2"
  }
}

# Associate LAN private subnet AZ-b with its route table
resource "aws_route_table_association" "lan_private_b" {
  subnet_id      = aws_subnet.lan_private_b.id
  route_table_id = aws_route_table.lan_private_b.id
}

# Private Route Table for HA subnet AZ-a
resource "aws_route_table" "ha_private_a" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rt-ha-fg-${var.project_name}-az1"
  }
}

# Associate HA private subnet AZ-a with its route table
resource "aws_route_table_association" "ha_private_a" {
  subnet_id      = aws_subnet.ha_private_a.id
  route_table_id = aws_route_table.ha_private_a.id
}

# Private Route Table for HA subnet AZ-b
resource "aws_route_table" "ha_private_b" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "rt-ha-fg-${var.project_name}-az2"
  }
}

# Associate HA private subnet AZ-b with its route table
resource "aws_route_table_association" "ha_private_b" {
  subnet_id      = aws_subnet.ha_private_b.id
  route_table_id = aws_route_table.ha_private_b.id
}