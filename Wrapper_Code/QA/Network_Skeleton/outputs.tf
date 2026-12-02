output "vpc_id" {
  value = module.qa_network_skeleton.vpc_id
}

output "vpc_cidr_block" {
  value = module.qa_network_skeleton.vpc_cidr_block
}

output "public_subnet_ids" {
  value = module.qa_network_skeleton.public_subnet_ids
}

output "frontend_subnet_ids" {
  value = module.qa_network_skeleton.frontend_subnet_ids
}

output "backend_subnet_ids" {
  value = module.qa_network_skeleton.backend_subnet_ids
}

output "database_subnet_ids" {
  value = module.qa_network_skeleton.database_subnet_ids
}

output "ssh_key_name" {
  value = module.qa_network_skeleton.ssh_key_name
}

