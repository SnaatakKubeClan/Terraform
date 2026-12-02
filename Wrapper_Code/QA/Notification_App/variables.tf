variable "aws_region" {
  description = "AWS region for QA Notification App deployment"
  type        = string
}

variable "environment" {
  description = "Target environment name"
  type        = string
}

variable "app_name" {
  description = "Application name"
  type        = string
}

variable "owner" {
  description = "Owner tag for all resources"
  type        = string
}

variable "cost_center" {
  description = "CostCenter tag for billing allocation"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for the Notification App Launch Template"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile name (e.g., for SSM access)"
  type        = string
  default     = null
}

variable "create_security_group" {
  description = "Whether to create a dedicated Security Group for the ASG"
  type        = bool
  default     = true
}

variable "app_port" {
  description = "Application port exposed by Notification App"
  type        = number
}

variable "min_size" {
  description = "Minimum number of instances in the ASG"
  type        = number
}

variable "max_size" {
  description = "Maximum number of instances in the ASG"
  type        = number
}

variable "desired_capacity" {
  description = "Desired number of instances in the ASG"
  type        = number
}

variable "enable_cpu_scaling" {
  description = "Enable CPU target tracking scaling policy"
  type        = bool
  default     = true
}

variable "cpu_target_value" {
  description = "Target CPU utilization percentage"
  type        = number
  default     = 70
}

variable "extra_tags" {
  description = "Additional standard tags merged onto all resources"
  type        = map(string)
  default     = {}
}

