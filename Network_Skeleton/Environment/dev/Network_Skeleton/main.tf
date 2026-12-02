
# ==================================================
# AWS PROVIDER
# ==================================================

provider "aws" {
  region = "ap-south-1"
}


# ==================================================
# SPRINT 5 NETWORK SKELETON MODULE
# ==================================================

module "network_skeleton" {
 source = "../../../Modules/Network_Skeleton"

  # VPC CONFIGURATION
  name              = "ot-ms-dev-sprint5"
  cidr_block        = "10.0.0.0/16"
  availability_zone = "ap-south-1a"
  # PUBLIC SUBNET A
  public_subnet_cidr = "10.0.0.0/27"
  public_subnet_name = "ot-ms-dev-sprint5-public-a"

  # PUBLIC SUBNET B
  public_subnet_b_cidr              = "10.0.0.128/27"
  public_subnet_b_name              = "ot-ms-dev-sprint5-public-b"
  public_subnet_b_availability_zone = "ap-south-1b"

  # PRIVATE SUBNETS
  frontend_subnet_cidr = "10.0.0.32/28"
  backend_subnet_cidr  = "10.0.0.64/27"
  database_subnet_cidr = "10.0.0.96/27"

  frontend_subnet_name = "ot-ms-dev-sprint5-frontend"
  backend_subnet_name  = "ot-ms-dev-sprint5-backend"
  database_subnet_name = "ot-ms-dev-sprint5-database"

  # NAT GATEWAY
  enable_nat_gateway = true

  # NETWORK ACL
  enable_network_acl = true


  # ROUTE 53
  enable_route53_private_zone = true
  private_domain_name         = "dev.otms.internal"

  enable_route53_public_zone = true
  public_domain_name         = "dev.otms.opstree.com"

  # PRIVATE DNS RECORDS
  private_dns_records = {}

  # SSH PUBLIC KEY
  ssh_public_key_file = "keys/ot-ms-dev-ssh-key.pub"

  # COMMON TAGS
  tags = {
    Application = "network"
    Owner       = "Anshul"
    Environment = "dev"
    CostCenter  = "KubeClan-DevOps"
  }
}
