output "launch_template_id" {
  description = "ID of the created Launch Template"
  value       = aws_launch_template.this.id
}

output "launch_template_latest_version" {
  description = "Latest version number of the Launch Template"
  value       = aws_launch_template.this.latest_version
}

output "autoscaling_group_id" {
  description = "ID of the Auto Scaling Group"
  value       = aws_autoscaling_group.this.id
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.this.name
}

output "autoscaling_group_arn" {
  description = "ARN of the Auto Scaling Group"
  value       = aws_autoscaling_group.this.arn
}

output "security_group_id" {
  description = "ID of the created Security Group (null if create_security_group is false)"
  value       = var.create_security_group ? aws_security_group.asg[0].id : null
}

output "cpu_scaling_policy_arn" {
  description = "ARN of the CPU Target Tracking scaling policy (null if disabled)"
  value       = var.enable_cpu_scaling ? aws_autoscaling_policy.cpu_target_tracking[0].arn : null
}

