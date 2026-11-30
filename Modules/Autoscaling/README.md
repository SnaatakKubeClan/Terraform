# Reusable Terraform Autoscaling Module (SCRUM-520)

Parameterized, reusable Terraform module for provisioning EC2 **Launch Templates**, **Auto Scaling Groups (ASG)**, **Target Group attachments**, **Target Tracking Scaling Policies** (CPU + optional ALB Request Count), and optional **Security Groups** across `dev`, `qa`, `staging`, and `prod` environments.

## Directory Structure
```text
Modules/Autoscaling/
├── main.tf        # Security Group (optional), Launch Template, ASG, Scaling Policies
├── variables.tf   # Parameterized inputs with validation
├── outputs.tf     # Launch Template, ASG, SG, and Policy outputs
├── versions.tf    # Terraform >= 1.5.0 and AWS provider ~> 5.0
└── README.md
```

## Usage Example
```hcl
module "attendance_autoscaling" {
  source = "../../Modules/Autoscaling"

  environment               = "dev"
  app_name                  = "attendance"
  owner                     = "Anurag"
  subnet_ids                = module.network.private_app_subnet_ids
  ami_id                    = "ami-032eca770b5d15e72"
  instance_type             = "t3.micro"
  iam_instance_profile_name = "otms-ssm-role"
  security_group_ids        = [aws_security_group.attendance.id]
  target_group_arns         = [aws_lb_target_group.attendance.arn]

  min_size         = 1
  max_size         = 3
  desired_capacity = 1
  cpu_target_value = 70
}
```

## Standard Tags
Every resource is tagged consistently with:
- `Application` (`otms-<environment>-<app_name>`)
- `Owner`
- `Environment`
- `CostCenter`
- `ManagedBy = "Terraform"`

