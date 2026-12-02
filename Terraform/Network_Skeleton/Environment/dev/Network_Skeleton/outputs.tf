
# ==================================================
# VPC OUTPUTS
# ==================================================

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "Primary CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "default_security_group_id" {
  description = "ID of the VPC default security group"
  value       = aws_default_security_group.default.id
}


# ==================================================
# SUBNET OUTPUTS
# ==================================================

output "public_subnet_ids" {
  description = "IDs of Public A and Public B subnets"
  value = [
    aws_subnet.public.id,
    aws_subnet.public_b.id
  ]
}

output "frontend_subnet_ids" {
  description = "IDs of Frontend private subnets"
  value       = [aws_subnet.frontend.id]
}

output "backend_subnet_ids" {
  description = "IDs of Backend private subnets"
  value       = [aws_subnet.backend.id]
}

output "database_subnet_ids" {
  description = "IDs of Database private subnets"
  value       = [aws_subnet.database.id]
}


# ==================================================
# INTERNET GATEWAY OUTPUT
# ==================================================

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.main.id
}


# ==================================================
# NAT GATEWAY OUTPUTS
# ==================================================

output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs"
  value       = aws_nat_gateway.main[*].id
}

output "nat_public_ips" {
  description = "List of NAT Gateway Elastic IP addresses"
  value       = aws_eip.nat[*].public_ip
}


# ==================================================
# ROUTE TABLE OUTPUTS
# ==================================================

output "public_route_table_id" {
  description = "ID of the Public Route Table"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "ID of the Private Route Table"
  value       = aws_route_table.private.id
}


# ==================================================
# NETWORK ACL OUTPUTS
# ==================================================

output "public_nacl_id" {
  description = "ID of the Public Network ACL"
  value       = try(aws_network_acl.public[0].id, null)
}

output "private_app_nacl_id" {
  description = "ID of the Private Application Network ACL"
  value       = try(aws_network_acl.private_app[0].id, null)
}

output "database_nacl_id" {
  description = "ID of the Private Database Network ACL"
  value       = try(aws_network_acl.private_db[0].id, null)
}


# ==================================================
# SSH KEY OUTPUT
# ==================================================

output "ssh_key_name" {
  description = "Name of the AWS SSH Key Pair"
  value       = aws_key_pair.ssh_key.key_name
}


# ==================================================
# ROUTE 53 OUTPUTS
# ==================================================

output "private_hosted_zone_id" {
  description = "ID of the Private Route 53 Hosted Zone"
  value       = try(aws_route53_zone.private[0].zone_id, null)
}

output "public_hosted_zone_id" {
  description = "ID of the Public Route 53 Hosted Zone"
  value       = try(aws_route53_zone.public[0].zone_id, null)
}

output "public_zone_name_servers" {
  description = "Name servers of the Public Route 53 Hosted Zone"
  value       = try(aws_route53_zone.public[0].name_servers, [])
}
