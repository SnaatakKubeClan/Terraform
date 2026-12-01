output "ssm_parameter_name" {
  description = "Name of the GitOps-managed SSM Parameter"
  value       = aws_ssm_parameter.gitops_config.name
}

output "ssm_parameter_arn" {
  description = "ARN of the GitOps-managed SSM Parameter"
  value       = aws_ssm_parameter.gitops_config.arn
}

output "ssm_parameter_version" {
  description = "Current version of the SSM Parameter"
  value       = aws_ssm_parameter.gitops_config.version
}

