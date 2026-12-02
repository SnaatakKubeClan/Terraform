# QA Environment Wrapper | Network Skeleton (`SCRUM-555`)

Terraform wrapper for deploying the **Network Skeleton** in the **QA** environment (`10.1.0.0/16`) using `Modules/Network_Skeleton`.

```bash
terraform fmt -check
terraform init
terraform validate
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

