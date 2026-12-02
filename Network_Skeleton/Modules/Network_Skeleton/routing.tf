
# ==================================================
# PUBLIC ROUTE TABLE
# ==================================================

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = merge(local.common_tags, {
    Name = "${var.name}-public-rt"
  })
}


# ==================================================
# PRIVATE ROUTE TABLE
# ==================================================

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = merge(local.common_tags, {
    Name = "${var.name}-private-rt"
  })
}


# ==================================================
# PUBLIC ROUTE THROUGH INTERNET GATEWAY
# ==================================================

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main.id
}


# ==================================================
# PRIVATE ROUTE THROUGH NAT GATEWAY
# ==================================================

resource "aws_route" "private_nat" {
  count = var.enable_nat_gateway ? 1 : 0

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main[0].id
}


# ==================================================
# PUBLIC SUBNET A ASSOCIATION
# ==================================================

resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}


# ==================================================
# PUBLIC SUBNET B ASSOCIATION
# ==================================================

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.public.id
}


# ==================================================
# FRONTEND SUBNET ASSOCIATION
# ==================================================

resource "aws_route_table_association" "frontend" {
  subnet_id      = aws_subnet.frontend.id
  route_table_id = aws_route_table.private.id
}


# ==================================================
# BACKEND SUBNET ASSOCIATION
# ==================================================

resource "aws_route_table_association" "backend" {
  subnet_id      = aws_subnet.backend.id
  route_table_id = aws_route_table.private.id
}


# ==================================================
# DATABASE SUBNET ASSOCIATION
# ==================================================

resource "aws_route_table_association" "database" {
  subnet_id      = aws_subnet.database.id
  route_table_id = aws_route_table.private.id
}
