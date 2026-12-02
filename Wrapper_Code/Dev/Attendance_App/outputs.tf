output "launch_template_id" {
  description = "ID of the Attendance App Launch Template"
  value       = module.attendance_asg.launch_template_id
}

output "autoscaling_group_name" {
  description = "Name of the Attendance App Auto Scaling Group"
  value       = module.attendance_asg.autoscaling_group_name
}

output "autoscaling_group_arn" {
  description = "ARN of the Attendance App Auto Scaling Group"
  value       = module.attendance_asg.autoscaling_group_arn
}

output "security_group_id" {
  description = "Security Group ID attached to the Attendance App ASG"
  value       = module.attendance_asg.security_group_id
}

output "cpu_scaling_policy_arn" {
  description = "ARN of the CPU Target Tracking scaling policy"
  value       = module.attendance_asg.cpu_scaling_policy_arn
}

