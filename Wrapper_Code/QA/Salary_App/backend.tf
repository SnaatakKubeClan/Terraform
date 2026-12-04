terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Replace the bucket with the approved QA Terraform state bucket.
  backend "s3" {
    bucket       = "REPLACE_WITH_QA_TFSTATE_BUCKET"
    key          = "qa/salary-app/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
