output "security_group_id" {
  description = "ID of the Pathnex security group"
  value       = aws_security_group.pathnex_sg.id
}

output "security_group_name" {
  description = "Name of the Pathnex security group"
  value       = aws_security_group.pathnex_sg.name
}