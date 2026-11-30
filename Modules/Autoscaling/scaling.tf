# ------------------------------------------------------------------------------
# Target Tracking Scaling Policies
# ------------------------------------------------------------------------------
resource "aws_autoscaling_policy" "cpu_target_tracking" {
  count = var.enable_cpu_scaling ? 1 : 0

  name                   = "${local.name_prefix}-cpu-scaling-policy"
  autoscaling_group_name = aws_autoscaling_group.this.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = var.cpu_target_value
  }
}

resource "aws_autoscaling_policy" "alb_request_tracking" {
  count = var.alb_resource_label != "" ? 1 : 0

  name                   = "${local.name_prefix}-alb-req-scaling-policy"
  autoscaling_group_name = aws_autoscaling_group.this.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"
      resource_label         = var.alb_resource_label
    }
    target_value = var.alb_request_count_target
  }
}

