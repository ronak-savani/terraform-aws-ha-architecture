resource "aws_security_group" "aws_healthchecks_th_mrt" {
  name        = "AWS-HEALTCHECKS-TH-MRT"
  description = "Security group for AWS healthchecks TH MRT"
  vpc_id      = var.vpc_id

  tags = {
    Name = "AWS-HEALTCHECKS-TH-MRT"
  }
}

#Outbound rule for AWS healthchecks TH MRT
resource "aws_security_group_rule" "aws_healthchecks_th_mrt_egress_all" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = "-1"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.aws_healthchecks_th_mrt.id
  description       = "Allow all outbound traffic"
}
