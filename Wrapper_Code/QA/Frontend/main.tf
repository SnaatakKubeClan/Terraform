provider "aws" {
  region = var.aws_region
}

# Fetch QA network infrastructure outputs
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "otms-dev-tfstate"
    key    = "qa/network-skeleton/terraform.tfstate"
    region = var.aws_region
  }
}

# Reusable Autoscaling module for QA Frontend
module "frontend_asg" {
  source = "git::https://github.com/SnaatakKubeClan/Terraform.git//Modules/Autoscaling?ref=SCRUM-520-ANURAAG"

  environment = var.environment
  app_name    = var.app_name
  owner       = var.owner
  cost_center = var.cost_center
  extra_tags  = var.extra_tags

  # QA Network Skeleton
  vpc_id     = data.terraform_remote_state.network.outputs.vpc_id
  subnet_ids = data.terraform_remote_state.network.outputs.frontend_subnet_ids
  key_name   = data.terraform_remote_state.network.outputs.ssh_key_name

  # Frontend instance configuration
  ami_id                    = var.ami_id
  instance_type             = var.instance_type
  iam_instance_profile_name = var.iam_instance_profile_name

  # Frontend Security Group
  create_security_group = true
  app_port              = var.app_port
  alb_security_group_id = var.alb_security_group_id
  ingress_cidr_blocks   = []

  # Application Load Balancer Target Group
  target_group_arns = [var.target_group_arn]

  # Auto Scaling configuration
  min_size                  = var.min_size
  max_size                  = var.max_size
  desired_capacity          = var.desired_capacity
  health_check_type         = "ELB"
  health_check_grace_period = 300

  # CPU-based scaling
  enable_cpu_scaling = var.enable_cpu_scaling
  cpu_target_value   = var.cpu_target_value

  # Optional ALB request-based scaling
  alb_resource_label       = var.alb_resource_label
  alb_request_count_target = var.alb_request_count_target
}
