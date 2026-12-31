
# Latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# EC2 IAM role
resource "aws_iam_role" "ec2_role" {
  name = "bitbank-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Name = "bitbank-ec2-role"
  }
}

# Systems Manager access
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# EC2 instance profile
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "bitbank-ec2-profile"
  role = aws_iam_role.ec2_role.name
}

# Permission to retrieve RDS credentials
resource "aws_iam_role_policy" "secrets_manager" {
  name = "bitbank-read-rds-secret"
  role = aws_iam_role.ec2_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "secretsmanager:GetSecretValue"
      ]

      Resource = var.db_secret_arn
    }]
  })
}

# BitBank EC2 instance
resource "aws_instance" "bitbank" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_tokens = "required"
  }

 
user_data = <<-EOF
  #!/bin/bash
  set -eux

  dnf install -y java-17-amazon-corretto-headless nginx ruby wget awscli python3

  # Store the RDS secret ARN for the deployment script
  mkdir -p /etc/bitbank
  printf '%s\n' "${var.db_secret_arn}" > /etc/bitbank/db-secret-arn
  chmod 600 /etc/bitbank/db-secret-arn

  # Start Nginx
  systemctl enable nginx
  systemctl start nginx

  # Install CodeDeploy agent
  cd /tmp
  wget https://aws-codedeploy-ap-southeast-2.s3.ap-southeast-2.amazonaws.com/latest/install
  chmod +x ./install
  ./install auto

  systemctl enable codedeploy-agent
  systemctl start codedeploy-agent
EOF


  tags = {
    Name = var.instance_name
  }
}




