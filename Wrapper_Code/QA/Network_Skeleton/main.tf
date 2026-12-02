provider "aws" {
  region = var.aws_region
}

module "qa_network_skeleton" {
  source = "git::https://github.com/SnaatakKubeClan/Terraform.git//Network_Skeleton/Modules/Network_Skeleton?ref=SCRUM-519-ANSHUL"

  name                              = var.name
  cidr_block                        = var.cidr_block
  availability_zone                 = var.availability_zone
  public_subnet_cidr                = var.public_subnet_cidr
  public_subnet_name                = var.public_subnet_name
  public_subnet_b_cidr              = var.public_subnet_b_cidr
  public_subnet_b_name              = var.public_subnet_b_name
  public_subnet_b_availability_zone = var.public_subnet_b_availability_zone
  frontend_subnet_cidr              = var.frontend_subnet_cidr
  backend_subnet_cidr               = var.backend_subnet_cidr
  database_subnet_cidr              = var.database_subnet_cidr
  frontend_subnet_name              = var.frontend_subnet_name
  backend_subnet_name               = var.backend_subnet_name
  database_subnet_name              = var.database_subnet_name
  enable_nat_gateway                = var.enable_nat_gateway
  enable_network_acl                = var.enable_network_acl
  enable_route53_private_zone       = var.enable_route53_private_zone
  private_domain_name               = var.private_domain_name
  enable_route53_public_zone        = var.enable_route53_public_zone
  public_domain_name                = var.public_domain_name
  ssh_public_key_file               = var.ssh_public_key_file
  tags                              = var.tags
}
