output "instance_id" {
  description = "BitBank EC2 instance ID"
  value       = aws_instance.bitbank.id
}

output "public_ip" {
  description = "BitBank EC2 public IP"
  value       = aws_instance.bitbank.public_ip
}

output "public_dns" {
  description = "BitBank EC2 public DNS"
  value       = aws_instance.bitbank.public_dns
}
output "ec2_role_name" {
  description = "IAM role attached to BitBank EC2"
  value       = aws_iam_role.ec2_role.name
}