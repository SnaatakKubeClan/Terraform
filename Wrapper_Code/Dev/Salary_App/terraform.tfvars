aws_region                = "ap-south-1"
environment               = "dev"
app_name                  = "salary"
owner                     = "Anshul"
cost_center               = "otms-dev"
ami_id                    = "ami-0879de097c2b3e3b8"
instance_type             = "t3.micro"
iam_instance_profile_name = "otms-ssm-role"
create_security_group     = true
app_port                  = 8080
min_size                  = 1
max_size                  = 3
desired_capacity          = 1
enable_cpu_scaling        = true
cpu_target_value          = 70

extra_tags = {
  Service   = "salary"
  Component = "backend"
  ManagedBy = "Terraform"
}

