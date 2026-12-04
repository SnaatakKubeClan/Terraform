# QA Frontend Terraform Wrapper

## Purpose
Deploys the Frontend application infrastructure in the QA environment
using the reusable Autoscaling Terraform module.

## Architecture
- Reads VPC and Frontend subnet IDs from QA Network Skeleton remote state.
- Reads the SSH key name from QA Network Skeleton.
- Creates a Frontend Launch Template.
- Creates a Frontend Auto Scaling Group.
- Creates a Frontend Security Group.
- Attaches the QA Frontend Target Group.
- Configures CPU-based target tracking.

## Prerequisites
- QA Network Skeleton must be deployed.
- QA Frontend AMI must exist.
- QA ALB Security Group must exist.
- QA Frontend Target Group must exist.
- S3 backend bucket must be accessible.

## Deployment
1. Update terraform.tfvars with actual QA resource IDs.
2. Run terraform init.
3. Run terraform validate.
4. Run terraform plan.
5. Review the plan before applying.
6. Run terraform apply only after approval.
