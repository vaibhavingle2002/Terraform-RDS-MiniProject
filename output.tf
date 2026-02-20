output "rds_instance_id" {
  description = "RDS instance ID"
  value       = aws_db_instance.rds_instance.id
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.rds_instance.endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = aws_db_instance.rds_instance.port
}