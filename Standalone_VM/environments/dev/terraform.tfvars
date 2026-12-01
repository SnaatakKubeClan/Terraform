aws_region  = "ap-south-1"
environment = "dev"
application = "otms"
owner       = "Maqbool"

# -------------------------------------------------------------------
# NETWORK TEAM REMOTE STATE CONFIG
# -------------------------------------------------------------------
network_state_bucket = "otms-dev-tfstate"
network_state_key    = "dev/network-skeleton/terraform.tfstate"
network_state_region = "ap-south-1"

# -------------------------------------------------------------------
# VM DEFINITIONS WITH CUSTOM AMI IMAGES
# -------------------------------------------------------------------
vms = {
  frontend = {
    instance_name = "frontend"
    instance_type = "t3.micro"
    ami_id        = "ami-09dc5eddf5641f8cc"
    subnet_type   = "frontend"
  },
  employee = {
    instance_name = "employee"
    instance_type = "t3.micro"
    ami_id        = "ami-0cd1cd76ae7d448e0"
    subnet_type   = "backend"
  },
  salary = {
    instance_name = "salary"
    instance_type = "t3.micro"
    ami_id        = "ami-0879de097c2b3e3b8"
    subnet_type   = "backend"
  },
  attendance = {
    instance_name = "attendance"
    instance_type = "t3.micro"
    ami_id        = "ami-046b1f0147e018c05"
    subnet_type   = "backend"
  },
  # notification = {
  #   instance_name = "otms-dev-notification"
  #   instance_type = "t3.micro"
  #   ami_id        = "ami-09f3ec12990a5128c"
  #   subnet_type   = "backend"
  # }
  # redis = {
  #   instance_name       = "redis"
  #   instance_type       = "t3.small"
  #   ami_id              = "ami-0redis-template-id"    
  #   subnet_type         = "database"
  # },
  # scylladb = {
  #   instance_name       = "scylladb"
  #   instance_type       = "t3.small"
  #   ami_id              = "ami-0scylladb-template-id" 
  #   subnet_type         = "database"
  # },
  # postgresql = {
  #   instance_name       = "postgresql"
  #   instance_type       = "t3.small"
  #   ami_id              = "ami-0postgres-template-id" 
  #   subnet_type         = "database"
  # }
}
