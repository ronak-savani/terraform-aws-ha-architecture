resource "aws_security_group" "zepl_trusted_sources" {
  name        = "ZEPL-TRUSTED-SOURCES"
  description = "Security group for ZEPL trusted sources"
  vpc_id      = var.vpc_id

  tags = {
    Name = "ZEPL-TRUSTED-SOURCES"
  }
}

#Inbound rule for ZEPL trusted sources
resource "aws_security_group_rule" "zepl_trusted_sources_ingress1" {
  type              = "ingress"
  from_port         = 500
  to_port           = 500
  protocol          = "udp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress2" {
  type              = "ingress"
  from_port         = 4500
  to_port           = 4500
  protocol          = "udp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress3" {
  type              = "ingress"
  from_port         = 4500
  to_port           = 4500
  protocol          = "udp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress4" {
  type              = "ingress"
  from_port         = 500
  to_port           = 500
  protocol          = "udp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress5" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["49.43.177.236/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "Anand temp udaipur non static"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress6" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["49.43.181.202/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "Deepak Sir UDAIPUR"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress7" {
  type              = "ingress"
  from_port         = 500
  to_port           = 500
  protocol          = "udp"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress8" {
  type              = "ingress"
  from_port         = 4500
  to_port           = 4500
  protocol          = "udp"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress9" {
  type              = "ingress"
  from_port         = 4500
  to_port           = 4500
  protocol          = "udp"
  cidr_blocks       = ["122.175.61.38/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "HARI DBA"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress10" {
  type              = "ingress"
  from_port         = 500
  to_port           = 500
  protocol          = "udp"
  cidr_blocks       = ["122.175.61.38/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "HARI DBA"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress11" {
  type              = "ingress"
  from_port         = 4500
  to_port           = 4500
  protocol          = "udp"
  cidr_blocks       = ["49.207.12.203/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "LAKSHMI DBA"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress12" {
  type              = "ingress"
  from_port         = 500
  to_port           = 500
  protocol          = "udp"
  cidr_blocks       = ["49.207.12.203/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "LAKSHMI DBA"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress13" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "temporary all traffic"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress14" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "temporary testing pxy"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress15" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "temporary testing pxy"
}

resource "aws_security_group_rule" "zepl_trusted_sources_ingress16" {
  type              = "ingress"
  from_port         = 10051
  to_port           = 10051
  protocol          = "tcp"
  cidr_blocks       = ["45.77.34.60/32"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
  description       = "ZABBIX SERVER"
}

#Outbound rule for ZEPL trusted sources
resource "aws_security_group_rule" "zepl_trusted_sources_egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.zepl_trusted_sources.id
}

