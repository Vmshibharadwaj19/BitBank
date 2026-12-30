output "rds_endpoint" {
  description = "RDS database endpoint"
  value       = aws_db_instance.bitbank.endpoint
}

output "rds_address" {
  value = aws_db_instance.bitbank.address
}

output "rds_port" {
  value = aws_db_instance.bitbank.port
}
output "db_secret_arn" {
  description = "ARN of the RDS-managed master password secret"
  value       = aws_db_instance.bitbank.master_user_secret[0].secret_arn
}