provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "poc" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Ticket      = "SCRUM-526"
  }
}
