output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.pathnex_vpc.id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public.id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = aws_subnet.private.id
}

output "security_group_id" {
  description = "Web security group ID"
  value       = aws_security_group.web_sg.id
}
