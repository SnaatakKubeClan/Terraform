module "ec2_instance" {
  source = "../../../Modules/EC2_Instance"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  instance_name = var.instance_name
  environment   = "dev"
}
