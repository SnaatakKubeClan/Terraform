variable "subnet_id" {
  description = "Subnet ID where EC2 instance will be created"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for EC2 security group"
  type        = string
}

variable "associate_public_ip_address" {
  description = "Whether to assign a public IP"
  type        = bool
  default     = true
}
