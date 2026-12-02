
# ==================================================
# VPC OUTPUTS
# ==================================================

output "vpc_id" {
  description = "Sprint 5 VPC ID"
  value       = module.network_skeleton.vpc_id
}

output "vpc_cidr_block" {
  description = "Sprint 5 VPC CIDR"
  value       = module.network_skeleton.vpc_cidr_block
}


# ==================================================
# SUBNET OUTPUTS
# ==================================================

output "public_subnet_ids" {
  value = module.network_skeleton.public_subnet_ids
}

output "frontend_subnet_ids" {
  value = module.network_skeleton.frontend_subnet_ids
}

output "backend_subnet_ids" {
  value = module.network_skeleton.backend_subnet_ids
}

output "database_subnet_ids" {
  value = module.network_skeleton.database_subnet_ids
}


# ==================================================
# GATEWAY OUTPUTS
# ==================================================

output "internet_gateway_id" {
  value = module.network_skeleton.internet_gateway_id
}

output "nat_gateway_ids" {
  value = module.network_skeleton.nat_gateway_ids
}

output "nat_public_ips" {
  value = module.network_skeleton.nat_public_ips
}


# ==================================================
# ROUTE TABLE OUTPUTS
# ==================================================

output "public_route_table_id" {
  value = module.network_skeleton.public_route_table_id
}

output "private_route_table_id" {
  value = module.network_skeleton.private_route_table_id
}


# ==================================================
# NETWORK ACL OUTPUTS
# ==================================================

output "public_nacl_id" {
  value = module.network_skeleton.public_nacl_id
}

output "private_app_nacl_id" {
  value = module.network_skeleton.private_app_nacl_id
}

output "database_nacl_id" {
  value = module.network_skeleton.database_nacl_id
}


# ==================================================
# SSH KEY OUTPUT
# ==================================================

output "ssh_key_name" {
  value = module.network_skeleton.ssh_key_name
}


# ==================================================
# ROUTE 53 OUTPUTS
# ==================================================

output "private_hosted_zone_id" {
  value = module.network_skeleton.private_hosted_zone_id
}

output "public_hosted_zone_id" {
  value = module.network_skeleton.public_hosted_zone_id
}

output "public_zone_name_servers" {
  value = module.network_skeleton.public_zone_name_servers
}
