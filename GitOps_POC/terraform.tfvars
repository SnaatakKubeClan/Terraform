aws_region       = "ap-south-1"
environment      = "dev"
application_name = "gitops-poc"
parameter_value  = "{\"service\":\"attendance\",\"replicas\":2,\"gitops_managed\":true}"

tags = {
  Application = "gitops-poc"
  Owner       = "kubeclan"
  Environment = "dev"
  CostCenter  = "otms-dev"
  ManagedBy   = "Terraform-GitOps"
}

