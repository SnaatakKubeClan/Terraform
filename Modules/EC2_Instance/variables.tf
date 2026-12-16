
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for EC2 deployment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the Security Group"
  type        = string
}

variable "associate_public_ip_address" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = true
}
