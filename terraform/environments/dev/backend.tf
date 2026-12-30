terraform {
  backend "s3" {
    bucket       = "bitbank-tfstate-126119523611-ap-southeast-2"
    use_lockfile = true
    encrypt      = true
    key          = "bitbank/dev/terraform.tfstate"
    region       = "ap-southeast-2"

  }
}