resource "aws_security_group" "mgmt_sg_th_mrt" {
  name        = "mgmt-sg-th-mrt"
  description = "Security group for MGMT TH MRT"
  vpc_id      = var.vpc_id

  tags = {
    Name = "MGMT-SG-TH-MRT"
  }
}

#Inbound rule for MGMT TH MRT
resource "aws_security_group_rule" "mgmt_sg_th_mrt_ingress_all" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["49.43.181.202/32",
                        "117.247.238.40/32"]
  security_group_id = aws_security_group.mgmt_sg_th_mrt.id
  description       = "deepak sir udaipur"
}

#Outbound rule for MGMT TH MRT
resource "aws_security_group_rule" "mgmt_sg_th_mrt_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.mgmt_sg_th_mrt.id
  description       = "Allow all outbound traffic"
}   
