terraform {
  required_version = ">= 1.5.0"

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

module "app_autoscaling" {
  for_each = var.apps
  source   = "../.."

  environment               = var.environment
  app_name                  = each.key
  owner                     = var.owner
  vpc_id                    = var.vpc_id
  subnet_ids                = var.subnet_ids
  ami_id                    = each.value.ami_id
  instance_type             = each.value.instance_type
  key_name                  = var.key_name
  iam_instance_profile_name = var.iam_instance_profile_name
  create_security_group     = true
  app_port                  = each.value.app_port
  ingress_cidr_blocks       = ["10.0.0.0/16"]
  min_size                  = each.value.min_size
  max_size                  = each.value.max_size
  desired_capacity          = each.value.desired_capacity
  health_check_type         = "EC2"
  enable_cpu_scaling        = true
  cpu_target_value          = 70
}

