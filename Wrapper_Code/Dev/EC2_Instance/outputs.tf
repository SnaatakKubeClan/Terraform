output "instance_id" {
  description = "Dev EC2 instance ID"
  value       = module.ec2_instance.instance_id
}

output "public_ip" {
  description = "Dev EC2 public IP"
  value       = module.ec2_instance.public_ip
}

output "private_ip" {
  description = "Dev EC2 private IP"
  value       = module.ec2_instance.private_ip
}
