aws_region  = "ap-south-1"
environment = "qa"
app_name    = "frontend"

owner       = "Shivam"
cost_center = "otms-qa"

# Replace with the actual QA Frontend AMI ID
ami_id = "ami-09dc5eddf5641f8cc"

instance_type             = "t3.micro"
iam_instance_profile_name = "otms-ssm-role"

# Frontend application port
app_port = 3000

# Replace with actual QA ALB Security Group ID
alb_security_group_id = "sg-REPLACE_WITH_QA_ALB_SG"

# Replace with actual QA Frontend Target Group ARN
target_group_arn = "arn:aws:elasticloadbalancing:ap-south-1:ACCOUNT_ID:targetgroup/REPLACE_ME"

min_size         = 1
max_size         = 3
desired_capacity = 1

enable_cpu_scaling = true
cpu_target_value   = 70

# Leave empty unless ALB request-based scaling is configured
alb_resource_label       = ""
alb_request_count_target = 100
