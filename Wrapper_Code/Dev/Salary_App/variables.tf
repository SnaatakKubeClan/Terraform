variable "aws_region" { type = string }
variable "environment" { type = string }
variable "app_name" { type = string }
variable "owner" { type = string }
variable "cost_center" { type = string }
variable "ami_id" { type = string }
variable "instance_type" { type = string }
variable "iam_instance_profile_name" {
  type    = string
  default = null
}
variable "create_security_group" {
  type    = bool
  default = true
}
variable "app_port" { type = number }
variable "min_size" { type = number }
variable "max_size" { type = number }
variable "desired_capacity" { type = number }
variable "enable_cpu_scaling" {
  type    = bool
  default = true
}
variable "cpu_target_value" {
  type    = number
  default = 70
}
variable "extra_tags" {
  type    = map(string)
  default = {}
}

