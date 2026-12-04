output "frontend_launch_template_id" {
  description = "Frontend Launch Template ID"
  value       = module.frontend_asg.launch_template_id
}

output "frontend_asg_id" {
  description = "Frontend Auto Scaling Group ID"
  value       = module.frontend_asg.autoscaling_group_id
}

output "frontend_asg_name" {
  description = "Frontend Auto Scaling Group name"
  value       = module.frontend_asg.autoscaling_group_name
}

output "frontend_asg_arn" {
  description = "Frontend Auto Scaling Group ARN"
  value       = module.frontend_asg.autoscaling_group_arn
}

output "frontend_security_group_id" {
  description = "Frontend Security Group ID"
  value       = module.frontend_asg.security_group_id
}

output "frontend_cpu_scaling_policy_arn" {
  description = "Frontend CPU scaling policy ARN"
  value       = module.frontend_asg.cpu_scaling_policy_arn
}
