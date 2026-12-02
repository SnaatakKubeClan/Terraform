output "launch_template_id" {
  description = "ID of the Notification App Launch Template"
  value       = module.notification_asg.launch_template_id
}

output "autoscaling_group_name" {
  description = "Name of the Notification App Auto Scaling Group"
  value       = module.notification_asg.autoscaling_group_name
}

output "autoscaling_group_arn" {
  description = "ARN of the Notification App Auto Scaling Group"
  value       = module.notification_asg.autoscaling_group_arn
}

output "security_group_id" {
  description = "Security Group ID attached to the Notification App ASG"
  value       = module.notification_asg.security_group_id
}

output "cpu_scaling_policy_arn" {
  description = "ARN of the CPU Target Tracking scaling policy"
  value       = module.notification_asg.cpu_scaling_policy_arn
}

