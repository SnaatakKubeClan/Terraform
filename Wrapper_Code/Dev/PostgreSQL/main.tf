terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "otms-dev-tfstate"
    key          = "dev/postgresql/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.aws_region
}

# -------------------------------------------------------------------
# VARIABLES (Dev PostgreSQL Configuration)
# -------------------------------------------------------------------
variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "application" {
  type    = string
  default = "otms"
}

variable "owner" {
  type    = string
  default = "Sarthak"
}

variable "instance_name" {
  type    = string
  default = "postgresql"
}

variable "instance_type" {
  type    = string
  default = "t3.small"
}

variable "ami_id" {
  type    = string
  default = "ami-045869cb369530f10"
}

variable "root_volume_size_gb" {
  type    = number
  default = 30
}

variable "root_volume_type" {
  type    = string
  default = "gp3"
}

variable "common_tags" {
  type = map(string)
  default = {
    ManagedBy = "Terraform"
    Component = "database"
    Service   = "postgresql"
  }
}

# -------------------------------------------------------------------
# REMOTE STATE & SECURITY GROUP LOOKUP
# -------------------------------------------------------------------
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "otms-dev-tfstate"
    key    = "dev/network-skeleton/terraform.tfstate"
    region = "ap-south-1"
  }
}

data "aws_security_group" "default" {
  name   = "default"
  vpc_id = data.terraform_remote_state.network.outputs.vpc_id
}

# -------------------------------------------------------------------
# MODULE CALL: Dev PostgreSQL via Maqbool's Standalone_VM
# -------------------------------------------------------------------
module "postgresql" {
  source = "git::https://github.com/SnaatakKubeClan/Terraform.git//Standalone_VM/modules/standalone-vm?ref=SCRUM-521-MAQBOOL"

  environment         = var.environment
  application         = var.application
  owner               = var.owner
  instance_name       = var.instance_name
  instance_type       = var.instance_type
  ami_id              = var.ami_id
  subnet_id           = data.terraform_remote_state.network.outputs.database_subnet_ids[0]
  security_group_ids  = [data.aws_security_group.default.id]
  key_name            = data.terraform_remote_state.network.outputs.ssh_key_name
  root_volume_size_gb = var.root_volume_size_gb
  root_volume_type    = var.root_volume_type
  common_tags         = var.common_tags
}

# -------------------------------------------------------------------
# OUTPUTS
# -------------------------------------------------------------------
output "postgresql_instance_id" {
  value = module.postgresql.instance_id
}

output "postgresql_private_ip" {
  value = module.postgresql.instance_private_ip
}

output "postgresql_vm_name" {
  value = module.postgresql.vm_name
}
