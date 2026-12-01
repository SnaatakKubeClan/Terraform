terraform {
  backend "s3" {
    bucket  = "otms-dev-tfstate"
    key     = "gitops-poc/terraform.tfstate"
    region  = "ap-south-1"
    encrypt = true
  }
}

