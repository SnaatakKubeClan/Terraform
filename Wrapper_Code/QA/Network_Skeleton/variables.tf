variable "aws_region" {
  type = string
}
variable "name" {
  type = string
}
variable "cidr_block" {
  type = string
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
  type = bool
}
variable "enable_network_acl" {
  type = bool
}
variable "enable_route53_private_zone" {
  type = bool
}
variable "private_domain_name" {
  type = string
}
variable "enable_route53_public_zone" {
  type = bool
}
variable "public_domain_name" {
  type = string
}
variable "ssh_public_key_file" {
  type = string
}
variable "tags" {
  type = map(string)
}

