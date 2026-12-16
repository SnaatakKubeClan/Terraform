
module "ec2_instance" {
  source = "../../../Modules/EC2_Instance"

  subnet_id     = var.subnet_id
  vpc_id        = var.vpc_id
  ami_id        = var.ami_id
  instance_type = var.instance_type
  instance_name = var.instance_name
  environment   = "dev"
}
