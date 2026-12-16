variable "ami_id" {
  description = "AMI ID for Dev EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Dev"
  type        = string
  default     = "t2.micro"
}

variable "instance_name" {
  description = "Name of Dev EC2 instance"
  type        = string
  default     = "poc-dev-ec2"
}
