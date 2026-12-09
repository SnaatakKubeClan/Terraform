provider "aws" {
  region = var.aws_region
}

# Read Dev Network Skeleton state
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "otms-dev-tfstate"
    key    = "dev/network-skeleton/terraform.tfstate"
    region = var.aws_region
  }
}

# Salary Application Security Group
resource "aws_security_group" "salary_app" {
  name        = "${var.application}-${var.environment}-salary-sg"
  description = "Security group for Salary Dev application"
  vpc_id      = data.terraform_remote_state.network.outputs.vpc_id

  ingress {
    description = "Allow Salary application traffic from VPC"

    from_port = var.app_port
    to_port   = var.app_port
    protocol  = "tcp"
    cidr_blocks = [
      data.terraform_remote_state.network.outputs.vpc_cidr_block
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.common_tags,
    {
      Name = "${var.application}-${var.environment}-salary-sg"
    }
  )
}

# Salary Application VM
module "salary_app" {
  source = "git::https://github.com/SnaatakKubeClan/Terraform.git//Modules/Standalone_VM?ref=SCRUM-521-MAQBOOL"

  environment   = var.environment
  application   = var.application
  owner         = var.owner
  instance_name = var.instance_name
  instance_type = var.instance_type
  ami_id        = var.ami_id

  subnet_id = data.terraform_remote_state.network.outputs.backend_subnet_ids[0]

  security_group_ids = [
    aws_security_group.salary_app.id
  ]

  key_name            = data.terraform_remote_state.network.outputs.ssh_key_name
  root_volume_size_gb = var.root_volume_size_gb
  root_volume_type    = var.root_volume_type
  common_tags         = var.common_tags
}
