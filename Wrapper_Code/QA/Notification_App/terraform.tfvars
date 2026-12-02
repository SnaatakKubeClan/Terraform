aws_region                = "ap-south-1"
environment               = "qa"
app_name                  = "notification"
owner                     = "Anurag"
cost_center               = "otms-qa"
ami_id                    = "ami-032eca770b5d15e72"
instance_type             = "t3.micro"
iam_instance_profile_name = "otms-ssm-role"
create_security_group     = true
app_port                  = 8081
min_size                  = 1
max_size                  = 3
desired_capacity          = 1
enable_cpu_scaling        = true
cpu_target_value          = 70

extra_tags = {
  Service   = "notification"
  Component = "backend"
  ManagedBy = "Terraform"
}

