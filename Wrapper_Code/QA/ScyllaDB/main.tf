provider "aws" {
  region = var.aws_region
}

data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "otms-dev-tfstate"
    key    = "qa/network-skeleton/terraform.tfstate"
    region = var.aws_region
  }
}

data "aws_security_group" "default" {
  name   = "default"
  vpc_id = data.terraform_remote_state.network.outputs.vpc_id
}

module "scylladb" {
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

