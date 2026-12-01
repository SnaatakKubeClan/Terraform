variable "aws_region" {
  description = "AWS region for GitOps POC resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "application_name" {
  description = "Application name for resource naming and tagging"
  type        = string
}

variable "parameter_value" {
  description = "JSON configuration value managed declaratively via Git"
  type        = string
}

variable "tags" {
  description = "Standard cost allocation and ownership tags"
  type        = map(string)
}

