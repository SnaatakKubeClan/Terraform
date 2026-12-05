output "launch_template_id" {
  description = "ID of the ScyllaDB Launch Template"
  value       = module.Scylladb_asg.launch_template_id
}

output "autoscaling_group_name" {
  description = "Name of the ScyllaDB Auto Scaling Group"
  value       = module.Scylladb_asg.autoscaling_group_name
}

output "autoscaling_group_arn" {
  description = "ARN of the ScyllaDB Auto Scaling Group"
  value       = module.Scylladb_asg.autoscaling_group_arn
}

output "security_group_id" {
  description = "Security Group ID attached to the ScyllaDB ASG"
  value       = module.Scylladb_asg.security_group_id
}

output "cpu_scaling_policy_arn" {
  description = "ARN of the CPU Target Tracking scaling policy"
  value       = module.Scylladb_asg.cpu_scaling_policy_arn
}
