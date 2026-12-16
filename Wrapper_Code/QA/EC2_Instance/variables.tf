variable "ami_id" {
  description = "AMI ID for QA EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for QA"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Name of QA EC2 instance"
  type        = string
  default     = "poc-qa-ec2"
}
variable "subnet_id" {
  type = string
}

variable "vpc_id" {
  type = string
}
