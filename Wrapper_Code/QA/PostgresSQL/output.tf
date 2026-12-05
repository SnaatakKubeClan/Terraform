output "autoscaling_group_arn" {
    description = "ARN of the Postgres Auto Scaling Group"
    value = module.postgres_autoscaling.autoscaling_group_arn
}

output "autoscaling_group_name" {
    description = "Name of the Postgres Auto Scaling Group"
    value       = module.postgres_autoscaling.autoscaling_group_name
}

output "launch_template_id" {
    description = "ID of the Postgres Launch Template"
    value = module.postgres_autoscaling.launch_template_id
}

output "security_group_id" {
  description = "Security Group ID attached to the Postgres ASG"
  value       = module.postgres_autoscaling.security_group_id
}

output "cpu_scaling_policy_arn" {
  description = "ARN of the CPU Target Tracking scaling policy"
  value       = module.postgres_autoscaling.cpu_scaling_policy_arn
}
