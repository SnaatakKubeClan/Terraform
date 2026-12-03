variable "aws_region" {
  description = "AWS region for Dev environment"
  type        = string
}

variable "name" {
  description = "Resource naming prefix"
  type        = string
}

variable "cidr_block" {
  description = "VPC CIDR block"
  type        = string
}

variable "availability_zone" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "public_subnet_name" {
  type = string
}

variable "public_subnet_b_cidr" {
  type = string
}

variable "public_subnet_b_name" {
  type = string
}

variable "public_subnet_b_availability_zone" {
  type = string
}

variable "frontend_subnet_cidr" {
  type = string
}

variable "backend_subnet_cidr" {
  type = string
}

variable "database_subnet_cidr" {
  type = string
}

variable "frontend_subnet_name" {
  type = string
}

variable "backend_subnet_name" {
  type = string
}

variable "database_subnet_name" {
  type = string
}

variable "enable_nat_gateway" {
  type    = bool
  default = true
}

variable "enable_network_acl" {
  type    = bool
  default = true
}

variable "enable_route53_private_zone" {
  type    = bool
  default = true
}

variable "private_domain_name" {
  type = string
}

variable "enable_route53_public_zone" {
  type    = bool
  default = true
}

variable "public_domain_name" {
  type = string
}

variable "private_dns_records" {
  type = map(object({
    ip  = string
    ttl = number
  }))
  default = {}
}

variable "ssh_public_key_file" {
  type    = string
  default = "keys/ot-ms-dev-ssh-key.pub"
}

variable "tags" {
  description = "Common organizational tags"
  type        = map(string)

  validation {
    condition = alltrue([
      for key in ["Application", "Owner", "Environment", "CostCenter"] :
      contains(keys(var.tags), key) &&
      trimspace(lookup(var.tags, key, "")) != ""
    ])

    error_message = "Application, Owner, Environment and CostCenter tags are mandatory."
  }
}
