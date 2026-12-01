provider "aws" {
  region = var.aws_region
}

resource "aws_ssm_parameter" "gitops_config" {
  name        = "/otms/${var.environment}/${var.application_name}/service-config"
  description = "Declaratively managed configuration via Terraform GitOps POC (SCRUM-610)"
  type        = "String"
  value       = var.parameter_value
  tags        = var.tags
}

