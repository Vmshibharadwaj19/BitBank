
variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "sgportec2"{
    default={
        http={
            port=80
        }
        https={
            port=443
        }
    }
}

variable "rdssg" {

    default = {
        mysql={
            port=3306
        }
    }
  
}