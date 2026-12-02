
# ==================================================
# GENERAL CONFIGURATION
# ==================================================

variable "name" {
  description = "Prefix for Sprint 5 Network Skeleton resources"
  type        = string
}

variable "cidr_block" {
  description = "Primary CIDR block for the VPC"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for network subnets"
  type        = string
}



# ==================================================
# PUBLIC SUBNET A CONFIGURATION
# ==================================================

variable "public_subnet_cidr" {
  description = "CIDR block for Public A subnet"
  type        = string
}

variable "public_subnet_name" {
  description = "Name tag for Public A subnet"
  type        = string
}


# ==================================================
# PUBLIC SUBNET B CONFIGURATION
# ==================================================

variable "public_subnet_b_cidr" {
  description = "CIDR block for Public B subnet"
  type        = string
}

variable "public_subnet_b_name" {
  description = "Name tag for Public B subnet"
  type        = string
}

variable "public_subnet_b_availability_zone" {
  description = "Availability Zone for Public B subnet"
  type        = string
}


# ==================================================
# PRIVATE SUBNET CONFIGURATION
# ==================================================

variable "frontend_subnet_cidr" {
  description = "CIDR block for Frontend subnet"
  type        = string
}

variable "backend_subnet_cidr" {
  description = "CIDR block for Backend subnet"
  type        = string
}

variable "database_subnet_cidr" {
  description = "CIDR block for Database subnet"
  type        = string
}

variable "frontend_subnet_name" {
  description = "Name tag for Frontend subnet"
  type        = string
}

variable "backend_subnet_name" {
  description = "Name tag for Backend subnet"
  type        = string
}

variable "database_subnet_name" {
  description = "Name tag for Database subnet"
  type        = string
}


# ==================================================
# NAT GATEWAY CONFIGURATION
# ==================================================

variable "enable_nat_gateway" {
  description = "Enable or disable NAT Gateway creation"
  type        = bool
  default     = true
}


# ==================================================
# NETWORK ACL CONFIGURATION
# ==================================================

variable "enable_network_acl" {
  description = "Enable or disable Network ACL creation"
  type        = bool
  default     = true
}



# ==================================================
# ROUTE 53 CONFIGURATION
# ==================================================

variable "enable_route53_private_zone" {
  description = "Enable or disable Private Hosted Zone"
  type        = bool
  default     = true
}

variable "private_domain_name" {
  description = "Private Route 53 domain name"
  type        = string
}

variable "enable_route53_public_zone" {
  description = "Enable or disable Public Hosted Zone"
  type        = bool
  default     = true
}

variable "public_domain_name" {
  description = "Public Route 53 domain name"
  type        = string
}

variable "private_dns_records" {
  description = "Private DNS records for internal services"

  type = map(object({
    ip  = string
    ttl = number
  }))

  default = {}
}

# ==================================================
# SSH KEY CONFIGURATION
# ==================================================

variable "ssh_public_key_file" {
  description = "Path of SSH public key file inside the module"
  type        = string
  default     = "keys/ot-ms-dev-ssh-key.pub"
}

# ==================================================
# COMMON TAG CONFIGURATION
# ==================================================

variable "tags" {
  description = "Common organizational tags for Network Skeleton resources"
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
