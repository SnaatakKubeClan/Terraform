aws_region          = "ap-south-1"
environment         = "qa"
application         = "otms"
owner               = "Anshul"
instance_name       = "employee-app"
instance_type       = "t3.small"
ami_id              = "ami-09dc5eddf5641f8cc"
root_volume_size_gb = 20
root_volume_type    = "gp3"

common_tags = {
  Application = "otms"
  Owner       = "Anshul"
  Environment = "qa"
  CostCenter  = "otms-qa"
}
