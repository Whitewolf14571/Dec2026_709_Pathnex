
output "ec2_instance_id" {
  description = "Day07 EC2 instance ID"
  value       = aws_instance.pathnex_ec2.id
}

output "ec2_public_ip" {
  description = "Public IP address"
  value       = aws_instance.pathnex_ec2.public_ip
}

output "ec2_public_dns" {
  description = "Public DNS name"
  value       = aws_instance.pathnex_ec2.public_dns
}

output "iam_role_name" {
  description = "IAM role name"
  value       = aws_iam_role.ec2_role.name
}

output "iam_instance_profile" {
  description = "IAM instance profile"
  value       = aws_iam_instance_profile.ec2_profile.name
}

output "security_group_id" {
  description = "Security group ID"
  value       = aws_security_group.ec2_sg.id
}
