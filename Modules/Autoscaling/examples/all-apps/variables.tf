variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "owner" {
  type    = string
  default = "Anurag"
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "key_name" {
  type    = string
  default = "kubeclan"
}

variable "iam_instance_profile_name" {
  type    = string
  default = "otms-ssm-role"
}

variable "apps" {
  type = map(object({
    ami_id           = string
    instance_type    = string
    app_port         = number
    min_size         = number
    max_size         = number
    desired_capacity = number
  }))
}

