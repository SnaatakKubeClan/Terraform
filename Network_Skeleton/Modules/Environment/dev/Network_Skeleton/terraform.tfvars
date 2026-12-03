aws_region = "ap-south-1"

name              = "ot-ms-dev-sprint5"
cidr_block        = "10.0.0.0/16"
availability_zone = "ap-south-1a"

public_subnet_cidr = "10.0.0.0/27"
public_subnet_name = "ot-ms-dev-sprint5-public-a"

public_subnet_b_cidr              = "10.0.0.128/27"
public_subnet_b_name              = "ot-ms-dev-sprint5-public-b"
public_subnet_b_availability_zone = "ap-south-1b"

frontend_subnet_cidr = "10.0.0.32/28"
backend_subnet_cidr  = "10.0.0.64/27"
database_subnet_cidr = "10.0.0.96/27"

frontend_subnet_name = "ot-ms-dev-sprint5-frontend"
backend_subnet_name  = "ot-ms-dev-sprint5-backend"
database_subnet_name = "ot-ms-dev-sprint5-database"

enable_nat_gateway = true
enable_network_acl = true

enable_route53_private_zone = true
private_domain_name         = "dev.otms.internal"

enable_route53_public_zone = true
public_domain_name         = "dev.otms.opstree.com"

private_dns_records = {}

ssh_public_key_file = "keys/ot-ms-dev-ssh-key.pub"

tags = {
  Application = "network"
  Owner       = "Anshul"
  Environment = "dev"
  CostCenter  = "KubeClan-DevOps"
}
