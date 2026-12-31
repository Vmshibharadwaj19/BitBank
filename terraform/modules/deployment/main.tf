resource "aws_s3_bucket" "artifacts"{

    bucket = var.artifact_bucket_name
    tags={
        Name="bitbank-deployment-bucket"
        project="bitbank"
    }
}

resource "aws_s3_bucket_versioning" "artifacts"{
    bucket=aws_s3_bucket.artifacts.id

    versioning_configuration {
      status = "Enabled"
    }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "artifacts"{
    bucket=aws_s3_bucket.artifacts.id
        rule{
            apply_server_side_encryption_by_default{
                sse_algorithm="AES256"
            }
        }
}

resource "aws_s3_bucket_public_access_block" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Disable ACL-based access
resource "aws_s3_bucket_ownership_controls" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}


# CodeDeploy application
resource "aws_codedeploy_app" "bitbank" {
  name             = "bitbank-application"
  compute_platform = "Server"
}


# CodeDeploy IAM role
resource "aws_iam_role" "codedeploy" {
  name = "bitbank-codedeploy-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "codedeploy.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

# AWS managed CodeDeploy service policy
resource "aws_iam_role_policy_attachment" "codedeploy" {
  role       = aws_iam_role.codedeploy.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRole"
}

resource "aws_codedeploy_deployment_group" "bitbank" {
  app_name              = aws_codedeploy_app.bitbank.name
  deployment_group_name = "bitbank-dev"
  service_role_arn      = aws_iam_role.codedeploy.arn

  deployment_config_name = "CodeDeployDefault.AllAtOnce"

  ec2_tag_set {
    ec2_tag_filter {
      key   = "Name"
      type  = "KEY_AND_VALUE"
      value = var.instance_name
    }
  }

  deployment_style {
    deployment_type   = "IN_PLACE"
    deployment_option = "WITHOUT_TRAFFIC_CONTROL"
  }
}
resource "aws_iam_role_policy" "ec2_artifact_access" {
  name = "bitbank-s3-artifact-access"
  role = var.ec2_role_name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:GetObjectVersion"
        ]

        Resource = "${aws_s3_bucket.artifacts.arn}/*"
      }
    ]
  })
}