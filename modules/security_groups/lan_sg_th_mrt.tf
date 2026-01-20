resource "aws_security_group" "lan_sg_th_mrt" {
  name        = "lan-sg-th-mrt"
  description = "Security group for LAN TH MRT"
  vpc_id      = var.vpc_id

  tags = {
    Name = "LAN-SG-TH-MRT"
  }
}

#Inbound rule for LAN TH MRT
resource "aws_security_group_rule" "lan_sg_th_mrt_ingress_all" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.lan_sg_th_mrt.id
  description       = "Allow all inbound traffic"
}

#Outbound rule for LAN TH MRT
resource "aws_security_group_rule" "lan_sg_th_mrt_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.lan_sg_th_mrt.id
  description       = "Allow all outbound traffic"
}
