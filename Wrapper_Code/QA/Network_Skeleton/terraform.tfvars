aws_region                        = "ap-south-1"
name                              = "ot-ms-qa"
cidr_block                        = "10.1.0.0/16"
availability_zone                 = "ap-south-1a"
public_subnet_cidr                = "10.1.1.0/24"
public_subnet_name                = "ot-ms-qa-public-a"
public_subnet_b_cidr              = "10.1.2.0/24"
public_subnet_b_name              = "ot-ms-qa-public-b"
public_subnet_b_availability_zone = "ap-south-1b"
frontend_subnet_cidr              = "10.1.10.0/24"
backend_subnet_cidr               = "10.1.20.0/24"
database_subnet_cidr              = "10.1.30.0/24"
frontend_subnet_name              = "ot-ms-qa-frontend"
backend_subnet_name               = "ot-ms-qa-backend"
database_subnet_name              = "ot-ms-qa-database"
enable_nat_gateway                = false
enable_network_acl                = true
enable_route53_private_zone       = false
private_domain_name               = "qa.otms.internal"
enable_route53_public_zone        = false
public_domain_name                = "qa.otms.example.com"
ssh_public_key_file               = "keys/ot-ms-dev-ssh-key.pub"

tags = {
  Application = "otms-qa-network"
  Owner       = "Sarthak"
  Environment = "qa"
  CostCenter  = "otms-qa"
  ManagedBy   = "Terraform"
}

