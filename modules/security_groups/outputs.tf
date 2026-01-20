output "f5_xc_all_ipv4_sg_id" {
  value = aws_security_group.f5_xc_all_ipv4.id
}

output "aws_healthchecks_th_mrt_sg_id" {
  value = aws_security_group.aws_healthchecks_th_mrt.id
}

output "zepl_trusted_sources_sg_id" {
  value = aws_security_group.zepl_trusted_sources.id
}

output "zepl_rudder_ports_sg_id" {
  value = aws_security_group.zepl_rudder_ports.id
}

output "ha_sg_th_mrt_sg_id" {
  value = aws_security_group.ha_sg_th_mrt.id
}

output "th_mrt_db_prd_sg_id" {
  value = aws_security_group.th_mrt_db_prd_sg.id
}

output "mgmt_sg_th_mrt_sg_id" {
  value = aws_security_group.mgmt_sg_th_mrt.id
}

output "lan_sg_th_mrt_sg_id" {
  value = aws_security_group.lan_sg_th_mrt.id
}