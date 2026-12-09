variable "aws_region" {
  type = string
}

variable "environment" {
  type = string
}

variable "application" {
  type = string
}

variable "owner" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "app_port" {
  type = number
}

variable "root_volume_size_gb" {
  type = number
}

variable "root_volume_type" {
  type = string
}

variable "common_tags" {
  type    = map(string)
  default = {}
}
