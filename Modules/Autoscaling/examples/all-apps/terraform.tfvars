aws_region                = "ap-south-1"
environment               = "dev"
owner                     = "Anurag"
vpc_id                    = "vpc-0a042144fb67d5b29"
subnet_ids                = ["subnet-0810df2d7ab1152ce"]
key_name                  = "kubeclan"
iam_instance_profile_name = "otms-ssm-role"

apps = {
  attendance = {
    ami_id           = "ami-032eca770b5d15e72"
    instance_type    = "t3.micro"
    app_port         = 8080
    min_size         = 1
    max_size         = 3
    desired_capacity = 1
  }
  salary = {
    ami_id           = "ami-0879de097c2b3e3b8"
    instance_type    = "t3.micro"
    app_port         = 8080
    min_size         = 1
    max_size         = 3
    desired_capacity = 1
  }
  notification = {
    ami_id           = "ami-032eca770b5d15e72"
    instance_type    = "t3.micro"
    app_port         = 8081
    min_size         = 1
    max_size         = 3
    desired_capacity = 1
  }
  employee = {
    ami_id           = "ami-032eca770b5d15e72"
    instance_type    = "t3.micro"
    app_port         = 8082
    min_size         = 1
    max_size         = 3
    desired_capacity = 1
  }
  frontend = {
    ami_id           = "ami-032eca770b5d15e72"
    instance_type    = "t3.micro"
    app_port         = 3000
    min_size         = 1
    max_size         = 3
    desired_capacity = 1
  }
}

