aws_region          = "ap-south-1"
environment         = "dev"
application         = "otms"
owner               = "Rani"
instance_name       = "redis"
instance_type       = "t3.micro"
ami_id              = "ami-045869cb369530f10"
root_volume_size_gb = 20
root_volume_type    = "gp3"

common_tags = {
  ManagedBy = "Terraform"
  Component = "middleware"
  Service   = "redis"
}

