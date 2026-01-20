resource "aws_security_group" "zepl_rudder_ports" {
  name        = "ZEPL-RUDDER-PORTS"
  description = "Security group for ZEPL rudder ports"
  vpc_id      = var.vpc_id

  tags = {
    Name = "ZEPL-RUDDER-PORTS"
  }
}

#Inbound rule for ZEPL Rudder ports
resource "aws_security_group_rule" "zepl_rudder_ports_ingress1" {
  type              = "ingress"
  from_port         = 2232
  to_port           = 2232
  protocol          = "tcp"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress2" {
  type              = "ingress"
  from_port         = 1812
  to_port           = 1812
  protocol          = "UDP"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress3" {
  type              = "ingress"
  from_port         = 8883
  to_port           = 8883
  protocol          = "tcp"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress4" {
  type              = "ingress"
  from_port         = 1813
  to_port           = 1813
  protocol          = "UDP"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "DEEPAK SIR UDAIPUR"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress5" {
  type              = "ingress"
  from_port         = 7777
  to_port           = 7777
  protocol          = "tcp"
  cidr_blocks       = ["117.247.238.40/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "DEEPAK SIR UDAIPUR"
}

#Inbound rule for ZEPL Rudder ports and Amd Office
resource "aws_security_group_rule" "zepl_rudder_ports_ingress6" {
  type              = "ingress"
  from_port         = 1813
  to_port           = 1813
  protocol          = "UDP"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress7" {
  type              = "ingress"
  from_port         = 8883
  to_port           = 8883
  protocol          = "tcp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress8" {
  type              = "ingress"
  from_port         = 1812
  to_port           = 1812
  protocol          = "UDP"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress9" {
  type              = "ingress"
  from_port         = 2232
  to_port           = 2232
  protocol          = "tcp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress10" {
  type              = "ingress"
  from_port         = 8883
  to_port           = 8883
  protocol          = "tcp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress11" {
  type              = "ingress"
  from_port         = 2232
  to_port           = 2232
  protocol          = "tcp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress12" {
  type              = "ingress"
  from_port         = 7777
  to_port           = 7777
  protocol          = "tcp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress13" {
  type              = "ingress"
  from_port         = 7777
  to_port           = 7777
  protocol          = "tcp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress14" {
  type              = "ingress"
  from_port         = 1812
  to_port           = 1812
  protocol          = "udp"
  cidr_blocks       = ["136.232.127.146/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

resource "aws_security_group_rule" "zepl_rudder_ports_ingress15" {
  type              = "ingress"
  from_port         = 1813
  to_port           = 1813
  protocol          = "udp"
  cidr_blocks       = ["27.109.20.62/32"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "AMD OFFICE"
}

#Outbound rule for ZEPL Rudder ports
resource "aws_security_group_rule" "zepl_rudder_ports_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.zepl_rudder_ports.id
  description       = "Allow all outbound traffic"
}

