output "autoscaling_groups" {
  description = "Map of created Auto Scaling Group names keyed by app"
  value       = { for k, m in module.app_autoscaling : k => m.autoscaling_group_name }
}

output "launch_templates" {
  description = "Map of created Launch Template IDs keyed by app"
  value       = { for k, m in module.app_autoscaling : k => m.launch_template_id }
}

