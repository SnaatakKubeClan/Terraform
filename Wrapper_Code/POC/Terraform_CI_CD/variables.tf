variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "bucket_name" {
  type        = string
  description = "Globally unique S3 bucket name for Terraform CI/CD POC"
}

variable "environment" {
  type    = string
  default = "qa"
}

variable "owner" {
  type    = string
  default = "Shivam"
}
