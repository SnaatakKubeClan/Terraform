# QA Environment Wrapper | Notification App (`SCRUM-560`)

Terraform wrapper for deploying the **Notification App** Auto Scaling infrastructure in the **QA** environment using the reusable `Modules/Autoscaling` module and outputs from `qa/network-skeleton/terraform.tfstate`.

## Prerequisites

- AWS credentials configured for account `638151077851` (`ap-south-1`)
- `qa/network-skeleton/terraform.tfstate` present in `s3://otms-dev-tfstate`

## Usage

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

## Outputs

| Name | Description |
|------|-------------|
| `launch_template_id` | ID of the Notification App Launch Template |
| `autoscaling_group_name` | Name of the Notification App Auto Scaling Group |
| `autoscaling_group_arn` | ARN of the Notification App Auto Scaling Group |
| `security_group_id` | Security Group ID attached to the Notification App ASG |
| `cpu_scaling_policy_arn` | ARN of the CPU Target Tracking scaling policy |

