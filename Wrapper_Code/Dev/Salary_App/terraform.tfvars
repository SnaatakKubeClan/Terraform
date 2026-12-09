aws_region  = "ap-south-1"
environment = "dev"
application = "otms"
owner       = "Anshul"

instance_name = "salary-app"
instance_type = "t3.micro"
ami_id        = "ami-0879de097c2b3e3b8"

app_port = 8080

root_volume_size_gb = 20
root_volume_type    = "gp3"

common_tags = {
  Application = "OTMS-dev-salary"
  Owner       = "Anshul"
  Environment = "dev"
  CostCenter  = "KubeClan-DevOps"
}
