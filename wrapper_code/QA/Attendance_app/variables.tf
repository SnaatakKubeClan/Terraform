variable "aws_region" {
  type        = string
  description = "AWS region for the Salary QA environment."
}

variable "environment" {
  type        = string
  description = "Deployment environment."
  validation {
    condition     = var.environment == "qa"
    error_message = "This wrapper is intended only for the QA environment."
  }
}

variable "app_name" {
  type        = string
  description = "Application name."
}

variable "owner" {
  type        = string
  description = "Resource owner/team value required by the Autoscaling module."
}

variable "cost_center" {
  type        = string
  description = "Cost allocation tag."
}

variable "ami_id" {
  type        = string
  description = "Approved AMI ID for QA."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type for QA."
}

variable "iam_instance_profile_name" {
  type        = string
  default     = null
  description = "Existing IAM instance profile name, if required."
}

variable "create_security_group" {
  type        = bool
  default     = true
  description = "Whether the module should create the Salary security group."
}

variable "app_port" {
  type        = number
  description = "Port on which the Salary application listens."
}

variable "min_size" {
  type        = number
  description = "Minimum ASG capacity."
}

variable "max_size" {
  type        = number
  description = "Maximum ASG capacity."
}

variable "desired_capacity" {
  type        = number
  description = "Desired ASG capacity."
}

variable "enable_cpu_scaling" {
  type        = bool
  default     = true
  description = "Enable CPU target-tracking scaling."
}

variable "cpu_target_value" {
  type        = number
  default     = 70
  description = "Average CPU utilization target for scaling."
}

variable "extra_tags" {
  type        = map(string)
  default     = {}
  description = "Additional resource tags."
}
