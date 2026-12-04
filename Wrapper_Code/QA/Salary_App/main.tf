# Read outputs from the QA Network Skeleton state.
# Confirm the QA state bucket/key with the infrastructure team before init.
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "REPLACE_WITH_QA_TFSTATE_BUCKET"
    key    = "qa/network-skeleton/terraform.tfstate"
    region = var.aws_region
  }
}

# Reuse the same Autoscaling module referenced by the SCRUM-539 Dev wrapper.
module "salary_asg" {
  source = "git::https://github.com/SnaatakKubeClan/Terraform.git//Modules/Autoscaling?ref=SCRUM-520-ANURAAG"

  environment               = var.environment
  app_name                  = var.app_name
  owner                     = var.owner
  cost_center               = var.cost_center
  extra_tags                = var.extra_tags
  vpc_id                    = data.terraform_remote_state.network.outputs.vpc_id
  subnet_ids                = data.terraform_remote_state.network.outputs.backend_subnet_ids
  key_name                  = data.terraform_remote_state.network.outputs.ssh_key_name
  ami_id                    = var.ami_id
  instance_type             = var.instance_type
  iam_instance_profile_name = var.iam_instance_profile_name
  create_security_group     = var.create_security_group
  app_port                  = var.app_port
  ingress_cidr_blocks       = [data.terraform_remote_state.network.outputs.vpc_cidr_block]
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  enable_cpu_scaling        = var.enable_cpu_scaling
  cpu_target_value          = var.cpu_target_value
}
