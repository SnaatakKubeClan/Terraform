aws_region                = "ap-south-1"
environment               = "dev"
app_name                  = "scylldb"
owner                     = "Priyanshu"
cost_center               = "otms-dev"
ami_id                    = "ami-092d83c01320af80c"
instance_type             = "t3.medium"
iam_instance_profile_name = "otms-ssm-role"
create_security_group     = true
app_port                  = 9042
min_size                  = 1
max_size                  = 3
desired_capacity          = 1
enable_cpu_scaling        = true
cpu_target_value          = 70

extra_tags = {
  Service   = "Scylldb"
  Component = "backend"
  ManagedBy = "Terraform"
}
