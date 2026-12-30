



output "vpc_id" {
  description = "BitBank VPC ID"
  value       = aws_vpc.bitbank.id
}

output "public_subnet_id" {
  description = "Public subnet ID for EC2"
  value       = aws_subnet.public.id
}

output "private_db_subnet_ids" {
  description = "Private subnet IDs for RDS"
  value = [
    aws_subnet.private_db_1.id,
    aws_subnet.private_db_2.id
  ]
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.bitbank.id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = aws_route_table.public.id
}
