aws_region    = "ap-south-1"
environment   = "qa"
application   = "otms"
owner         = "Shivam"
instance_name = "frontend"

ami_id        = "ami-09dc5eddf5641f8cc"
instance_type = "t3.micro"

root_volume_size_gb = 20
root_volume_type    = "gp3"

common_tags = {
  ManagedBy = "Terraform"
  Component = "frontend"
  Service   = "frontend"
}
