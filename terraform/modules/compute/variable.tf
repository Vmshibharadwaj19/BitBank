variable "subnet_id" {
  description = "Public subnet ID for EC2"
  type        = string
}

variable "security_group_id" {
  description = "EC2 security group ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "bitbank-server"
}
variable "db_secret_arn" {
  description = "ARN of the BitBank RDS master password secret"
  type        = string
}