aws_region          = "ap-south-1"
environment         = "qa"
application         = "otms"
owner               = "Maqbool"
instance_name       = "scylladb"
instance_type       = "t3.small"
ami_id              = "ami-045869cb369530f10"
root_volume_size_gb = 30
root_volume_type    = "gp3"

common_tags = {
  ManagedBy = "Terraform"
  Component = "database"
  Service   = "scylladb"
}

