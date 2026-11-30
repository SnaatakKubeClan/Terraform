variable "aws_region" {
  description = "AWS region for deploying Auto Scaling resources"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Target deployment environment (e.g., dev, qa, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, qa, staging, prod."
  }
}

variable "app_name" {
  description = "Application/service name used in resource naming and tags (e.g., attendance, salary, notification)"
  type        = string
}

variable "owner" {
  description = "Owner or team responsible for the resources"
  type        = string
  default     = "Anurag"
}

variable "cost_center" {
  description = "Cost center tag for billing and cost allocation"
  type        = string
  default     = "KubeClan-DevOps"
}

variable "extra_tags" {
  description = "Additional custom tags merged onto all taggable resources"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC ID where the Auto Scaling security group (if created) will reside"
  type        = string
  default     = ""
}

variable "subnet_ids" {
  description = "List of subnet IDs for the Auto Scaling Group"
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) > 0
    error_message = "At least one subnet_id must be provided for the Auto Scaling Group."
  }
}

variable "ami_id" {
  description = "AMI ID used by the Launch Template"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the Launch Template"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Optional EC2 SSH key pair name"
  type        = string
  default     = null
}

variable "iam_instance_profile_name" {
  description = "Optional IAM instance profile name (e.g., for SSM Session Manager)"
  type        = string
  default     = null
}

variable "user_data" {
  description = "Optional raw cloud-init / shell user_data script (will be base64-encoded automatically)"
  type        = string
  default     = null
}

variable "ebs_volume_size" {
  description = "Root EBS volume size in GiB"
  type        = number
  default     = 20
}

variable "ebs_volume_type" {
  description = "Root EBS volume type"
  type        = string
  default     = "gp3"
}

variable "ebs_encrypted" {
  description = "Whether the root EBS volume is encrypted"
  type        = bool
  default     = true
}

variable "create_security_group" {
  description = "Whether to create a dedicated Security Group for the ASG instances"
  type        = bool
  default     = false
}

variable "security_group_ids" {
  description = "Existing Security Group IDs to attach to the Launch Template"
  type        = list(string)
  default     = []
}

variable "app_port" {
  description = "Application port opened when create_security_group is true"
  type        = number
  default     = 8080
}

variable "alb_security_group_id" {
  description = "Optional ALB Security Group ID allowed to reach app_port when create_security_group is true"
  type        = string
  default     = null
}

variable "ingress_cidr_blocks" {
  description = "CIDR blocks allowed to reach app_port when create_security_group is true and alb_security_group_id is null"
  type        = list(string)
  default     = []
}

variable "min_size" {
  description = "Minimum number of instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances in the Auto Scaling Group"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired number of instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "health_check_type" {
  description = "Health check type for the ASG (EC2 or ELB)"
  type        = string
  default     = "ELB"

  validation {
    condition     = contains(["EC2", "ELB"], var.health_check_type)
    error_message = "health_check_type must be either EC2 or ELB."
  }
}

variable "health_check_grace_period" {
  description = "Seconds after instance launch before health checks begin"
  type        = number
  default     = 300
}

variable "target_group_arns" {
  description = "List of ALB/NLB Target Group ARNs to attach to the ASG"
  type        = list(string)
  default     = []
}

variable "enable_cpu_scaling" {
  description = "Enable Target Tracking scaling policy based on average CPU utilization"
  type        = bool
  default     = true
}

variable "cpu_target_value" {
  description = "Target average CPU utilization percentage for scaling"
  type        = number
  default     = 70
}

variable "alb_resource_label" {
  description = "Optional ALB/TargetGroup resource label (app/<lb>/<id>/targetgroup/<tg>/<id>) to enable ALBRequestCountPerTarget scaling"
  type        = string
  default     = ""
}

variable "alb_request_count_target" {
  description = "Target request count per target when alb_resource_label is provided"
  type        = number
  default     = 100
}

