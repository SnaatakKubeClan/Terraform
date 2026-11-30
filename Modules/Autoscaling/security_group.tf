# ------------------------------------------------------------------------------
# Optional Security Group for Auto Scaling Instances
# ------------------------------------------------------------------------------
resource "aws_security_group" "asg" {
  count = var.create_security_group ? 1 : 0

  name        = "${local.name_prefix}-asg-sg"
  description = "Security group for ${local.name_prefix} Auto Scaling instances"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.alb_security_group_id != null ? [var.alb_security_group_id] : []
    content {
      description     = "Allow application traffic from ALB"
      from_port       = var.app_port
      to_port         = var.app_port
      protocol        = "tcp"
      security_groups = [ingress.value]
    }
  }

  dynamic "ingress" {
    for_each = length(var.ingress_cidr_blocks) > 0 ? [var.ingress_cidr_blocks] : []
    content {
      description = "Allow application traffic from configured CIDRs"
      from_port   = var.app_port
      to_port     = var.app_port
      protocol    = "tcp"
      cidr_blocks = ingress.value
    }
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-asg-sg"
  })

  lifecycle {
    create_before_destroy = true
  }
}

