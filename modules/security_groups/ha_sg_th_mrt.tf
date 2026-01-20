resource "aws_security_group" "ha_sg_th_mrt" {
  name        = "ha-sg-th-mrt"
  description = "Security group for HA TH MRT"
  vpc_id      = var.vpc_id

  tags = {
    Name = "HA-SG-TH-MRT"
  }
}

#Inbound rule for HA TH MRT
resource "aws_security_group_rule" "ha_sg_th_mrt_ingress_all" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ha_sg_th_mrt.id
  description       = "Allow all inbound traffic"
}

#Outbound rule for HA TH MRT
resource "aws_security_group_rule" "ha_sg_th_mrt_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ha_sg_th_mrt.id
  description       = "Allow all outbound traffic"
}
