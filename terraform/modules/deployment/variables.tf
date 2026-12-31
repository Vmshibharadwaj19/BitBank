variable "artifact_bucket_name"{
    description="the bucket name of s3"
    type = string
}

variable "instance_name"{
    description = "ec2 instance name"
    type = string
}

variable "ec2_role_name" {
  description = "EC2 IAM role name"
  type        = string
}