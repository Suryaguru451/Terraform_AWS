resource "aws_autoscaling_policy" "target_policy" {
  name                   = "avg_cpu_policy"
  policy_type = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"
      resource_label =  "${module.alb.arn_suffix}/${module.alb.target_groups["my_TG1"].arn_suffix}"
    }
    
    target_value = 40.0
  }
  
  estimated_instance_warmup = 180
  autoscaling_group_name = aws_autoscaling_group.my_autoscaling_config.name
}
