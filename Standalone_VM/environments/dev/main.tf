terraform {
  backend "s3" {
    bucket       = "otms-dev-tfstate"
    key          = "dev/standalone-vm/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true # Terraform >= 1.10
  }

  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# -------------------------------------------------------------------
# 1. DATA BLOCK: Fetch Network Outputs
# -------------------------------------------------------------------
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = var.network_state_bucket
    key    = var.network_state_key
    region = var.network_state_region
  }
}

# -------------------------------------------------------------------
# 2. DATA BLOCK: Fetch Default Security Group
# -------------------------------------------------------------------
data "aws_security_group" "default" {
  name   = "default"
  vpc_id = data.terraform_remote_state.network.outputs.vpc_id
}

# -------------------------------------------------------------------
# 3. LOCAL MAPPING (Names/Output Keys from JSON)
# -------------------------------------------------------------------
locals {
  # Subnet IDs referenced directly from outputs
  subnets = {
    frontend = data.terraform_remote_state.network.outputs.frontend_subnet_ids[0]
    backend  = data.terraform_remote_state.network.outputs.backend_subnet_ids[0]
    database = data.terraform_remote_state.network.outputs.database_subnet_ids[0]
  }

  # Security Group fetched dynamically by Name
  security_group_ids = [data.aws_security_group.default.id]

  # SSH Key Name from JSON output
  ssh_key_name = data.terraform_remote_state.network.outputs.ssh_key_name
}

# -------------------------------------------------------------------
# 4. VM CREATION LOOP
# -------------------------------------------------------------------
module "vm" {
  source   = "../../modules/standalone-vm"
  for_each = var.vms

  environment        = var.environment
  application        = var.application
  owner              = var.owner
  instance_name      = each.value.instance_name
  instance_type      = each.value.instance_type
  ami_id             = each.value.ami_id
  subnet_id          = local.subnets[each.value.subnet_type]
  security_group_ids = local.security_group_ids
  key_name           = local.ssh_key_name
}
