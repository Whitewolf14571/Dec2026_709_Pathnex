
output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web_server.id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.web_server.public_ip
}

output "instance_type" {
  description = "Instance type of the EC2 server"
  value       = aws_instance.web_server.instance_type
}

output "instance_name" {
  description = "Name of the EC2 instance"
  value       = aws_instance.web_server.tags["Name"]
}

output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}
