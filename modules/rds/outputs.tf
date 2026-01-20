output "rds_endpoint" {
  description = "The connection endpoint"
  value       = aws_db_instance.default.endpoint
}

output "rds_id" {
  description = "The RDS instance ID"
  value       = aws_db_instance.default.id
}
