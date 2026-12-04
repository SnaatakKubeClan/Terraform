variable "aws_region" {
  description = "AWS region for QA deployment"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "qa"
}

variable "app_name" {
  description = "Frontend application name"
  type        = string
  default     = "frontend"
}

variable "owner" {
  description = "Resource owner"
  type        = string
  default     = "Shivam"
}

variable "cost_center" {
  description = "Cost center"
  type        = string
  default     = "otms-qa"
}

variable "ami_id" {
  description = "AMI ID for QA Frontend instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile for EC2"
  type        = string
  default     = "otms-ssm-role"
}

variable "app_port" {
  description = "Frontend application port"
  type        = number
  default     = 3000
}

variable "alb_security_group_id" {
  description = "QA Application Load Balancer Security Group ID"
  type        = string
}

variable "target_group_arn" {
  description = "QA Frontend Target Group ARN"
  type        = string
}

variable "min_size" {
  description = "Minimum ASG capacity"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum ASG capacity"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired ASG capacity"
  type        = number
  default     = 1
}

variable "enable_cpu_scaling" {
  description = "Enable CPU target tracking"
  type        = bool
  default     = true
}

variable "cpu_target_value" {
  description = "Target average CPU utilization"
  type        = number
  default     = 70
}

variable "alb_resource_label" {
  description = "Optional ALB resource label for request-based scaling"
  type        = string
  default     = ""
}

variable "alb_request_count_target" {
  description = "Target requests per ALB target"
  type        = number
  default     = 100
}

variable "extra_tags" {
  description = "Additional resource tags"
  type        = map(string)
  default = {
    Service     = "frontend"
    Component   = "frontend"
    Environment = "qa"
    ManagedBy   = "Terraform"
  }
}
