
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"

  default_tags {
    tags = {
      Project     = "BitBank"
      Environment = "dev"
      ManagedBy   = "Terraform"
    }
  }
}

module "network" {
  source = "../../modules/network"

  vpc_cidr                 = "10.0.0.0/16"
  public_subnet_cidr       = "10.0.1.0/24"
  private_db_subnet_1_cidr = "10.0.11.0/24"
  private_db_subnet_2_cidr = "10.0.12.0/24"
}

module "security" {
  source = "../../modules/security"

  vpc_id = module.network.vpc_id
}
module "database" {
  source = "../../modules/database"

  private_subnet_ids = module.network.private_db_subnet_ids

  rds_security_group_id = module.security.rds_security_group_id

  db_name     = "bitbank"
  db_username = "bitbankadmin"
}
module "compute" {
  source = "../../modules/compute"

  subnet_id         = module.network.public_subnet_id
  security_group_id = module.security.ec2_security_group_id

  instance_type = "t3.small"
  instance_name = "bitbank-server"

  db_secret_arn = module.database.db_secret_arn
}
module "deployment" {
  source = "../../modules/deployment"

  artifact_bucket_name = "bitbank-deployment-artifacts-126119523611-ap-southeast-2"

  instance_name = "bitbank-server"

  ec2_role_name = module.compute.ec2_role_name
}
module "github_oidc" {
  source = "../../modules/github-oidc"

  github_org          = "Vmshibharadwaj19"
  github_repo         = "BitBank"
  artifact_bucket_arn = module.deployment.artifact_bucket_arn
}