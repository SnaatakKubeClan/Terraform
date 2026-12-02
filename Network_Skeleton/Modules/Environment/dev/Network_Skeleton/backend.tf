terraform {
  backend "s3" {
    bucket       = "otms-dev-tfstate"
    key          = "dev/network-skeleton/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
