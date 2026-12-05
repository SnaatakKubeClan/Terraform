# Dev Environment Wrapper | Redis (`SCRUM-544`)

Terraform wrapper for deploying **Redis** in the **Dev** environment using `Standalone_VM` and `dev/network-skeleton/terraform.tfstate`.

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan -var-file="terraform.tfvars"
```

