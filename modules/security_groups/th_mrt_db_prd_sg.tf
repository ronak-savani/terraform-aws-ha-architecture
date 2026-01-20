resource "aws_security_group" "th_mrt_db_prd_sg" {
  name        = "TH-MRT-DB-PRD-SG"
  description = "Security group for TH MRT DB PRD"
  vpc_id      = var.vpc_id

  tags = {
    Name = "TH-MRT-DB-PRD-SG"
  }
}

#Inbound rule for TH MRT DB PRD
resource "aws_security_group_rule" "th_mrt_db_prd_sg_ingress_db" {
  type              = "ingress"
  from_port         = 3306
  to_port           = 3306
  protocol          = "tcp"
  cidr_blocks       = ["10.0.2.0/26"]
  security_group_id = aws_security_group.th_mrt_db_prd_sg.id
  description       = "allow from lan traffic"
}

resource "aws_security_group_rule" "th_mrt_db_prd_sg_ingress_pxy" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = "tcp"
  cidr_blocks       = ["10.0.2.0/26"]
  security_group_id = aws_security_group.th_mrt_db_prd_sg.id
  description       = "allow from pxy traffic"
}

#Outbound rule for TH MRT DB PRD
resource "aws_security_group_rule" "th_mrt_db_prd_sg_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.th_mrt_db_prd_sg.id
  description       = "Allow all outbound traffic"
}