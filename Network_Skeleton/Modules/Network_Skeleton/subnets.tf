
# ==================================================
# PUBLIC SUBNET A
# ==================================================

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = var.public_subnet_name
    Tier = "public"
  })
}


# ==================================================
# PUBLIC SUBNET B
# ==================================================

resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_b_cidr
  availability_zone       = var.public_subnet_b_availability_zone
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = var.public_subnet_b_name
    Tier = "public"
  })
}



# ==================================================
# FRONTEND PRIVATE SUBNET
# ==================================================

resource "aws_subnet" "frontend" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.frontend_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = var.frontend_subnet_name
    Tier = "private-app"
  })
}


# ==================================================
# BACKEND PRIVATE SUBNET
# ==================================================

resource "aws_subnet" "backend" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.backend_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = var.backend_subnet_name
    Tier = "private-app"
  })
}


# ==================================================
# DATABASE PRIVATE SUBNET
# ==================================================

resource "aws_subnet" "database" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.database_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = var.database_subnet_name
    Tier = "private-db"
  })
}
