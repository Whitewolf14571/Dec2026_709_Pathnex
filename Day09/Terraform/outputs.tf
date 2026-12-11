output "launch_template_id" {
  description = "ID of the EC2 Launch Template"
  value       = aws_launch_template.pathnex.id
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.pathnex.name
}

output "autoscaling_group_min_size" {
  value = aws_autoscaling_group.pathnex.min_size
}

output "autoscaling_group_max_size" {
  value = aws_autoscaling_group.pathnex.max_size
}
