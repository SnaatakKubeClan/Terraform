# Salary App — QA Wrapper (SCRUM-557)

This wrapper follows the structure and module wiring used by the SCRUM-539 Dev Salary App wrapper.

## Reused module

- Module path: `Modules/Autoscaling`
- Source ref: `SCRUM-520-ANURAAG`
- Resources/outputs exposed by the module are not redefined in this wrapper.

## QA-specific configuration

- Environment: `qa`
- Application: `salary`
- CostCenter: `KubeClan-DevOps`
- State key: `qa/salary-app/terraform.tfstate`
- Network remote-state key: `qa/network-skeleton/terraform.tfstate`

## Before running Terraform

The supplied Dev wrapper does not establish the QA backend bucket, QA network-state bucket/key, QA AMI, or QA sizing. Confirm these with the team and replace all `REPLACE_WITH_...` values. Review `terraform.tfvars.example` and create a local `terraform.tfvars` with approved QA values. Do not commit credentials or sensitive values.

The IAM instance profile `otms-ssm-role`, application port `8080`, instance type `t3.micro`, and ASG sizing are carried over as provisional examples from the Dev wrapper; confirm they are valid for QA.

## Commands

Run from this directory after filling the QA configuration:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform show tfplan
```

Do not run `terraform apply` until the QA plan has been reviewed and approved.

## Important

The wrapper consumes these outputs from the QA Network Skeleton remote state:

- `vpc_id`
- `backend_subnet_ids`
- `ssh_key_name`
- `vpc_cidr_block`

Confirm that the QA Network Skeleton state exports these exact output names. If its outputs differ, update the references in `main.tf`.

This wrapper uses the existing Autoscaling module. It does not create a new Salary module.
