variable "aws_region" { type = string }
variable "environment" { type = string }
variable "application" { type = string }
variable "owner" { type = string }

# Network Team's Remote State Config
variable "network_state_bucket" { type = string }
variable "network_state_key" { type = string }
variable "network_state_region" { type = string }

# VMs configuration map
variable "vms" {
  type = map(object({
    instance_name = string
    instance_type = string
    ami_id        = string
    subnet_type   = string
  }))
}
