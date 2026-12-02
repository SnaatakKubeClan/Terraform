
# ==================================================
# PUBLIC NETWORK ACL
# ==================================================

resource "aws_network_acl" "public" {
  count = var.enable_network_acl ? 1 : 0

  vpc_id = aws_vpc.main.id

  # Associate Public A and Public B subnets
  subnet_ids = [
    aws_subnet.public.id,
    aws_subnet.public_b.id
  ]

  # HTTP - Port 80
  ingress {
    rule_no    = 100
    action     = "allow"
    protocol   = "tcp"
    from_port  = 80
    to_port    = 80
    cidr_block = "0.0.0.0/0"
  }

  # HTTPS - Port 443
  ingress {
    rule_no    = 200
    action     = "allow"
    protocol   = "tcp"
    from_port  = 443
    to_port    = 443
    cidr_block = "0.0.0.0/0"
  }

  # Ephemeral Ports - Return Traffic
  ingress {
    rule_no    = 300
    action     = "allow"
    protocol   = "tcp"
    from_port  = 1024
    to_port    = 65535
    cidr_block = "0.0.0.0/0"
  }

  # Outbound Traffic
  egress {
    rule_no    = 100
    action     = "allow"
    protocol   = "-1"
    from_port  = 0
    to_port    = 0
    cidr_block = "0.0.0.0/0"
  }

  tags = merge(local.common_tags, {
    Name = "${var.name}-public-nacl"
  })
}


# ==================================================
# PRIVATE APPLICATION NETWORK ACL
# ==================================================

resource "aws_network_acl" "private_app" {
  count = var.enable_network_acl ? 1 : 0

  vpc_id = aws_vpc.main.id

  subnet_ids = [
    aws_subnet.frontend.id,
    aws_subnet.backend.id
  ]

  # Frontend - React - Port 3000
  ingress {
    rule_no    = 100
    action     = "allow"
    protocol   = "tcp"
    from_port  = 3000
    to_port    = 3000
    cidr_block = var.cidr_block
  }

  # Employee Backend - Port 8080
  ingress {
    rule_no    = 200
    action     = "allow"
    protocol   = "tcp"
    from_port  = 8080
    to_port    = 8080
    cidr_block = var.cidr_block
  }

  # Attendance Backend - Port 8081
  ingress {
    rule_no    = 210
    action     = "allow"
    protocol   = "tcp"
    from_port  = 8081
    to_port    = 8081
    cidr_block = var.cidr_block
  }

  # Salary Backend - Port 8082
  ingress {
    rule_no    = 220
    action     = "allow"
    protocol   = "tcp"
    from_port  = 8082
    to_port    = 8082
    cidr_block = var.cidr_block
  }

  # Notification Backend - Port 8085
  ingress {
    rule_no    = 230
    action     = "allow"
    protocol   = "tcp"
    from_port  = 8085
    to_port    = 8085
    cidr_block = var.cidr_block
  }

  # Ephemeral Ports - Return Traffic
  ingress {
    rule_no    = 300
    action     = "allow"
    protocol   = "tcp"
    from_port  = 1024
    to_port    = 65535
    cidr_block = "0.0.0.0/0"
  }

  # Outbound Traffic
  egress {
    rule_no    = 100
    action     = "allow"
    protocol   = "-1"
    from_port  = 0
    to_port    = 0
    cidr_block = "0.0.0.0/0"
  }

  tags = merge(local.common_tags, {
    Name = "${var.name}-private-app-nacl"
  })
}


# ==================================================
# PRIVATE DATABASE NETWORK ACL
# ==================================================

resource "aws_network_acl" "private_db" {
  count = var.enable_network_acl ? 1 : 0

  vpc_id = aws_vpc.main.id

  subnet_ids = [
    aws_subnet.database.id
  ]

  # PostgreSQL - Port 5432
  ingress {
    rule_no    = 100
    action     = "allow"
    protocol   = "tcp"
    from_port  = 5432
    to_port    = 5432
    cidr_block = var.cidr_block
  }

  # Redis - Port 6379
  ingress {
    rule_no    = 200
    action     = "allow"
    protocol   = "tcp"
    from_port  = 6379
    to_port    = 6379
    cidr_block = var.cidr_block
  }

  # ScyllaDB - Port 9042
  ingress {
    rule_no    = 300
    action     = "allow"
    protocol   = "tcp"
    from_port  = 9042
    to_port    = 9042
    cidr_block = var.cidr_block
  }

  # Ephemeral Ports - Return Traffic
  ingress {
    rule_no    = 400
    action     = "allow"
    protocol   = "tcp"
    from_port  = 1024
    to_port    = 65535
    cidr_block = "0.0.0.0/0"
  }

  # Outbound Traffic
  egress {
    rule_no    = 100
    action     = "allow"
    protocol   = "-1"
    from_port  = 0
    to_port    = 0
    cidr_block = "0.0.0.0/0"
  }

  tags = merge(local.common_tags, {
    Name = "${var.name}-private-db-nacl"
  })
}
