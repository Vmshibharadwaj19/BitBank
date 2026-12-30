variable "vpc_cidr" {
  description = "CIDR block for BitBank VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "private_db_subnet_1_cidr" {
  description = "First private database subnet CIDR"
  type        = string
}

variable "private_db_subnet_2_cidr" {
  description = "Second private database subnet CIDR"
  type        = string
}