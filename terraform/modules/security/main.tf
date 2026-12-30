
# EC2 Security Group
resource "aws_security_group" "ec2" {
  name        = "bitbank-ec2-sg"
  description = "Security group for BitBank EC2"
  vpc_id      = var.vpc_id

  tags = {
    Name = "ec2-sg"
  }
}

# Allow HTTP
resource "aws_vpc_security_group_ingress_rule" "ec2_http" {
for_each = var.sgportec2
  security_group_id = aws_security_group.ec2.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = each.value.port
  to_port           = each.value.port
  ip_protocol       = "tcp"
}



# EC2 outbound traffic
resource "aws_vpc_security_group_egress_rule" "ec2_outbound" {
  security_group_id = aws_security_group.ec2.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# RDS Security Group
resource "aws_security_group" "rds" {
  name        = "bitbank-rds-sg"
  description = "Security group for BitBank RDS"
  vpc_id      = var.vpc_id

  tags = {
    Name = "rds-sg"
  }
}

# Allow MySQL only from EC2 Security Group
resource "aws_vpc_security_group_ingress_rule" "rds_mysql" {
    for_each = var.rdssg
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = aws_security_group.ec2.id
  from_port                    = each.value.port
  to_port                      = each.value.port
  ip_protocol                  = "tcp"
}
