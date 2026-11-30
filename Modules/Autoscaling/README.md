# AWS Auto Scaling Terraform Module (`SCRUM-520`)

Reusable, parameterized Terraform module for provisioning EC2 **Launch Templates**, **Auto Scaling Groups**, **Target Tracking Scaling Policies** (CPU & ALB Request Count), and optional **Security Groups** following HashiCorp's Standard Module Structure.

## Directory Structure

```text
Modules/Autoscaling/
├── main.tf              # Launch Template & Auto Scaling Group
├── security_group.tf    # Optional application Security Group
├── scaling.tf           # Target Tracking Scaling Policies (CPU & ALB)
├── variables.tf         # Validated input variables
├── outputs.tf           # Module outputs
├── versions.tf          # Terraform & provider version constraints
├── README.md            # Module documentation (terraform-docs format)
└── examples/
    └── all-apps/        # Multi-app for_each deployment example
```

## Usage

### Single Application (Wrapper Code)

```hcl
module "attendance_asg" {
  source = "../../Modules/Autoscaling"

  environment               = "dev"
  app_name                  = "attendance"
  owner                     = "Anurag"
  vpc_id                    = module.network.vpc_id
  subnet_ids                = module.network.private_app_subnet_ids
  ami_id                    = data.aws_ami.attendance.id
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

### Multiple Applications (`for_each`)

See [`examples/all-apps`](./examples/all-apps) for deploying `attendance`, `salary`, `notification`, `employee`, and `frontend` simultaneously using `for_each`.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | ~> 5.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_autoscaling_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_group) | resource |
| [aws_autoscaling_policy.alb_request_tracking](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_policy) | resource |
| [aws_autoscaling_policy.cpu_target_tracking](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/autoscaling_policy) | resource |
| [aws_launch_template.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/launch_template) | resource |
| [aws_security_group.asg](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ami_id"></a> [ami\_id](#input\_ami\_id) | AMI ID used by the Launch Template | `string` | n/a | yes |
| <a name="input_app_name"></a> [app\_name](#input\_app\_name) | Application/service name used in resource naming and tags | `string` | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Target deployment environment (`dev`, `qa`, `staging`, `prod`) | `string` | n/a | yes |
| <a name="input_subnet_ids"></a> [subnet\_ids](#input\_subnet\_ids) | List of subnet IDs for the Auto Scaling Group | `list(string)` | n/a | yes |
| <a name="input_alb_request_count_target"></a> [alb\_request\_count\_target](#input\_alb\_request\_count\_target) | Target request count per target when `alb_resource_label` is set | `number` | `100` | no |
| <a name="input_alb_resource_label"></a> [alb\_resource\_label](#input\_alb\_resource\_label) | Optional ALB/TargetGroup resource label for request-count scaling | `string` | `""` | no |
| <a name="input_alb_security_group_id"></a> [alb\_security\_group\_id](#input\_alb\_security\_group\_id) | Optional ALB Security Group ID allowed to reach `app_port` | `string` | `null` | no |
| <a name="input_app_port"></a> [app\_port](#input\_app\_port) | Application port opened when `create_security_group` is true | `number` | `8080` | no |
| <a name="input_cost_center"></a> [cost\_center](#input\_cost\_center) | Cost center tag for billing and cost allocation | `string` | `"KubeClan-DevOps"` | no |
| <a name="input_cpu_target_value"></a> [cpu\_target\_value](#input\_cpu\_target\_value) | Target average CPU utilization percentage for scaling | `number` | `70` | no |
| <a name="input_create_security_group"></a> [create\_security\_group](#input\_create\_security\_group) | Whether to create a dedicated Security Group for the ASG instances | `bool` | `false` | no |
| <a name="input_desired_capacity"></a> [desired\_capacity](#input\_desired\_capacity) | Desired number of instances in the Auto Scaling Group | `number` | `1` | no |
| <a name="input_ebs_encrypted"></a> [ebs\_encrypted](#input\_ebs\_encrypted) | Whether the root EBS volume is encrypted | `bool` | `true` | no |
| <a name="input_ebs_volume_size"></a> [ebs\_volume\_size](#input\_ebs\_volume\_size) | Root EBS volume size in GiB | `number` | `20` | no |
| <a name="input_ebs_volume_type"></a> [ebs\_volume\_type](#input\_ebs\_volume\_type) | Root EBS volume type | `string` | `"gp3"` | no |
| <a name="input_enable_cpu_scaling"></a> [enable\_cpu\_scaling](#input\_enable\_cpu\_scaling) | Enable Target Tracking scaling policy based on average CPU utilization | `bool` | `true` | no |
| <a name="input_extra_tags"></a> [extra\_tags](#input\_extra\_tags) | Additional custom tags merged onto all taggable resources | `map(string)` | `{}` | no |
| <a name="input_health_check_grace_period"></a> [health\_check\_grace\_period](#input\_health\_check\_grace\_period) | Seconds after instance launch before health checks begin | `number` | `300` | no |
| <a name="input_health_check_type"></a> [health\_check\_type](#input\_health\_check\_type) | Health check type for the ASG (`EC2` or `ELB`) | `string` | `"ELB"` | no |
| <a name="input_iam_instance_profile_name"></a> [iam\_instance\_profile\_name](#input\_iam\_instance\_profile\_name) | Optional IAM instance profile name (e.g., `otms-ssm-role`) | `string` | `null` | no |
| <a name="input_ingress_cidr_blocks"></a> [ingress\_cidr\_blocks](#input\_ingress\_cidr\_blocks) | CIDR blocks allowed to reach `app_port` when `alb_security_group_id` is null | `list(string)` | `[]` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | EC2 instance type for the Launch Template | `string` | `"t3.micro"` | no |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Optional EC2 SSH key pair name | `string` | `null` | no |
| <a name="input_max_size"></a> [max\_size](#input\_max\_size) | Maximum number of instances in the Auto Scaling Group | `number` | `3` | no |
| <a name="input_min_size"></a> [min\_size](#input\_min\_size) | Minimum number of instances in the Auto Scaling Group | `number` | `1` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | Owner or team responsible for the resources | `string` | `"Anurag"` | no |
| <a name="input_security_group_ids"></a> [security\_group\_ids](#input\_security\_group\_ids) | Existing Security Group IDs to attach to the Launch Template | `list(string)` | `[]` | no |
| <a name="input_target_group_arns"></a> [target\_group\_arns](#input\_target\_group\_arns) | List of ALB/NLB Target Group ARNs to attach to the ASG | `list(string)` | `[]` | no |
| <a name="input_user_data"></a> [user\_data](#input\_user\_data) | Optional raw cloud-init user\_data script (base64-encoded automatically) | `string` | `null` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | VPC ID where the Auto Scaling security group (if created) will reside | `string` | `""` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_autoscaling_group_arn"></a> [autoscaling\_group\_arn](#output\_autoscaling\_group\_arn) | ARN of the Auto Scaling Group |
| <a name="output_autoscaling_group_id"></a> [autoscaling\_group\_id](#output\_autoscaling\_group\_id) | ID of the Auto Scaling Group |
| <a name="output_autoscaling_group_name"></a> [autoscaling\_group\_name](#output\_autoscaling\_group\_name) | Name of the Auto Scaling Group |
| <a name="output_cpu_scaling_policy_arn"></a> [cpu\_scaling\_policy\_arn](#output\_cpu\_scaling\_policy\_arn) | ARN of the CPU Target Tracking scaling policy (null if disabled) |
| <a name="output_launch_template_id"></a> [launch\_template\_id](#output\_launch\_template\_id) | ID of the created Launch Template |
| <a name="output_launch_template_latest_version"></a> [launch\_template\_latest\_version](#output\_launch\_template\_latest\_version) | Latest version number of the Launch Template |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | ID of the created Security Group (null if `create_security_group` is false) |
<!-- END_TF_DOCS -->
