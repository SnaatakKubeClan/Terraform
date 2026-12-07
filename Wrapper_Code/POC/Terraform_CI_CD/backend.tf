terraform {
  backend "s3" {
    bucket       = "ot-ms-dev-tfstate"
    key          = "scrum-526/qa/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
