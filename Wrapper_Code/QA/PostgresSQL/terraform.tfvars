aws_region                = "ap-south-1"
environment               = "qa"
app_name                  = "postgres"
owner                     = "Priyanshu"
cost_center               = "otms-qa"
ami_id                    = "ami-07e493083d14f7ded"
instance_type             = "t3.medium"
iam_instance_profile_name = "otms-ssm-role"
create_security_group     = true
app_port                  = 5432
min_size                  = 1
max_size                  = 3
desired_capacity          = 1
enable_cpu_scaling        = true
cpu_target_value          = 70

extra_tags = {
  Service   = "Postgres"
  Component = "backend"
  ManagedBy = "Terraform"
}
