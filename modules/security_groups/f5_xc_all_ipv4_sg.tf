resource "aws_security_group" "f5_xc_all_ipv4" {
  name        = "F5_XC_ALL_IPv4"
  description = "Security group for F5 XC all IPv4"
  vpc_id      = var.vpc_id

  tags = {
    Name = "F5_XC_ALL_IPV4"
  }
}

#Inbound Rule F5_XC_ALL_IPv4
resource "aws_security_group_rule" "f5_xc_all_ipv4_https_americas" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks = [
    "84.54.61.0/25",
    "159.60.180.0/24",
    "159.60.190.0/24",
    "159.60.168.0/24",
    "23.158.32.0/25",
    "185.94.143.0/25",
    "159.60.174.0/24",
    "5.182.215.0/25",
    "84.54.62.0/25",
    "159.60.176.0/24",
    "185.94.142.0/25"
  ]
  security_group_id = aws_security_group.f5_xc_all_ipv4.id
  description       = "Americas"
}

resource "aws_security_group_rule" "f5_xc_all_ipv4_https_Asia" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks = [
    "159.60.166.0/24",
    "103.135.59.0/25",
    "103.135.58.128/25",
    "159.60.164.0/24",
    "103.135.56.128/25",
    "159.60.186.0/24",
    "159.60.170.0/24",
    "103.135.58.0/25",
    "103.135.57.0/25",
    "159.60.172.0/24",
    "159.60.191.0/24",
    "159.60.184.0/24",
    "159.60.189.0/24",
    "103.135.56.0/25"
  ]
  security_group_id = aws_security_group.f5_xc_all_ipv4.id
  description       = "Asia"
}

#inbound Rule F5_XC_ALL_IPv4
resource "aws_security_group_rule" "f5_xc_all_ipv4_https_Europe" {
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks = [
    "159.60.162.0/24",
    "185.56.154.0/25",
    "5.182.212.0/25",
    "5.182.213.128/25",
    "159.60.182.0/24",
    "159.60.160.0/24",
    "5.182.213.0/25",
    "159.60.178.0/24",
    "84.54.60.0/25",
    "5.182.214.0/25",
    "159.60.188.0/24"
  ]
  security_group_id = aws_security_group.f5_xc_all_ipv4.id
  description       = "Europe"
}

#Outbound Rule F5_XC_ALL_IPv4
resource "aws_security_group_rule" "f5_xc_all_ipv4_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.f5_xc_all_ipv4.id
  description       = "Allow all outbound traffic"
}