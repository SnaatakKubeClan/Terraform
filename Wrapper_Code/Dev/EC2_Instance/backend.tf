terraform {
  backend "s3" {
    bucket       = "terraform-poc-anshul-2026"
    key          = "terraform-poc/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
