# ------------------------------------------
# Data Sources
# ------------------------------------------

# Private App Subnet A
data "aws_subnet" "dev-otms-backend" {
  filter {
    name   = "tag:Name"
    values = ["dev-otms-backend"]
  }
}

# Salary Launch Template
data "aws_launch_template" "main" {
  name = "ot-ms-dev-salary-lt"
}

# Salary Target Group
data "aws_lb_target_group" "main" {
  name = "ot-ms-dev-salary-tg"
}

# ------------------------------------------
# Salary Auto Scaling Group
# ------------------------------------------

resource "aws_autoscaling_group" "main" {

  name             = "ot-ms-dev-salary-asg"
  min_size         = 1
  max_size         = 2
  desired_capacity = 1

  # Both Private App Subnets
  vpc_zone_identifier = [
    data.aws_subnet.dev-otms-backend.id
  ]

  # Attach Salary Target Group
  target_group_arns = [
    data.aws_lb_target_group.main.arn
  ]

  # ELB Health Checks
  health_check_type         = "ELB"
  health_check_grace_period = 120

  # Launch Template Configuration
  launch_template {
    id      = data.aws_launch_template.main.id
    version = "$Latest"
  }

  # Rolling Instance Refresh
  instance_refresh {
    strategy = "Rolling"

    preferences {
      min_healthy_percentage = 50
    }
  }

  # Instance Tags
  tag {
    key                 = "Name"
    value               = "ot-ms-dev-salary-asg"
    propagate_at_launch = true
  }

  tag {
    key                 = "Application"
    value               = "salary"
    propagate_at_launch = true
  }

  tag {
    key                 = "Owner"
    value               = "Vashishtha"
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = "dev"
    propagate_at_launch = true
  }

  tag {
    key                 = "CostCenter"
    value               = "KubeClan-DevOps"
    propagate_at_launch = true
  }

  lifecycle {
    ignore_changes = [desired_capacity]
  }
}

# ------------------------------------------
# Output
# ------------------------------------------

output "asg_name" {
  value = aws_autoscaling_group.main.name
}
