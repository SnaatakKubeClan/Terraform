output "launch_template_id" {
  description = "ID of the Salary QA launch template."
  value       = module.salary_asg.launch_template_id
}

output "autoscaling_group_name" {
  description = "Name of the Salary QA Auto Scaling Group."
  value       = module.salary_asg.autoscaling_group_name
}

output "security_group_id" {
  description = "ID of the Salary QA security group."
  value       = module.salary_asg.security_group_id
}
